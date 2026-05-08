`timescale 1ns/1ps

// Helper module for Multiply-Accumulate (MAC) operation
module mac_unit #(
    parameter DATA_W = 8
) (
    input [DATA_W-1:0] data,
    input [DATA_W-1:0] weight,
    output [2*DATA_W-1:0] result
);
    assign result = data * weight;
endmodule

// Main module for 3D convolution
module conv3d #(
    parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output reg [DATA_W+4:0] voxel_out, // Adjust output width based on kernel size
    output reg valid_out,
    output reg done
);

    // Internal registers for buffering
    reg [DATA_W-1:0] line_buffer[0:K2-1][0:W-1]; // Line buffer for rows
    reg [DATA_W-1:0] frame_buffer[0:K1-1][0:K2-1][0:W-1]; // Frame buffer for slices

    // Pipeline registers for valid signal
    reg [2:0] valid_pipeline;

    // Registers for sliding window
    reg [DATA_W-1:0] window[K1*K2*K3-1:0];
    integer i, j, k, idx;

    // Step 1: Setup input buffering for 3D data
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset condition: Clear all buffers and registers
            for (i = 0; i < K2; i = i + 1)
                for (j = 0; j < W; j = j + 1)
                    line_buffer[i][j] <= 0;
            for (i = 0; i < K1; i = i + 1)
                for (j = 0; j < K2; j = j + 1)
                    for (k = 0; k < W; k = k + 1)
                        frame_buffer[i][j][k] <= 0;
            valid_out <= 0;
            done <= 0;
            valid_pipeline <= 0;
        end else if (valid_in) begin
            // Shift and load new voxel into the buffers
            for (i = K2-1; i > 0; i = i - 1)
                for (j = 0; j < W; j = j + 1)
                    line_buffer[i][j] <= line_buffer[i-1][j];
            line_buffer[0][0] <= voxel_in;  // Assume serial input for simplicity
            for (i = K1-1; i > 0; i = i - 1)
                for (j = 0; j < K2; j = j + 1)
                    for (k = 0; k < W; k = k + 1)
                        frame_buffer[i][j][k] <= frame_buffer[i-1][j][k];
            for (j = 0; j < K2; j = j + 1)
                for (k = 0; k < W; k = k + 1)
                    frame_buffer[0][j][k] <= line_buffer[j][k];
        end
    end

    // Step 2: Implement logic for forming sliding windows
    always @(*) begin
        idx = 0;
        for (i = 0; i < K1; i = i + 1) begin
            for (j = 0; j < K2; j = j + 1) begin
                for (k = 0; k < K3; k = k + 1) begin
                    window[idx] = frame_buffer[i][j][k];
                    idx = idx + 1;
                end
            end
        end
    end

    // Step 3: Design and implement pipelined MAC array for convolution
    reg [2*DATA_W-1:0] mac_results[K1*K2*K3-1:0];
    wire [2*DATA_W-1:0] kernel_weights[K1*K2*K3-1:0];
    
    generate
        genvar n;
        for (n = 0; n < K1*K2*K3; n = n + 1) begin : mac_gen
            mac_unit #(.DATA_W(DATA_W)) mac (
                .data(window[n]),
                .weight(kernel[n*DATA_W+:DATA_W]),
                .result(mac_results[n])
            );
            assign kernel_weights[n] = kernel[n*DATA_W+:DATA_W];
        end
    endgenerate

    // Added pipeline registers for handling latency correctly
    reg [2*DATA_W+4:0] pipeline_reg;

    // Step 4: Implement control logic for valid and done signals
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            voxel_out <= 0;
            valid_out <= 0;
            done <= 0;
            pipeline_reg <= 0;
            valid_pipeline <= 0;
        end else begin
            // Pipeline the valid signal to match data latency
            valid_pipeline <= {valid_pipeline[1:0], valid_in};

            // Accumulate MAC results
            reg [2*DATA_W+4:0] sum; // Adjust width for accumulation
            sum = 0;
            for (i = 0; i < K1*K2*K3; i = i + 1)
                sum = sum + mac_results[i];
            pipeline_reg <= sum;
            
            // Align the output with the valid signal pipeline
            voxel_out <= pipeline_reg[DATA_W+4:0]; // Adjust to fit output width
            valid_out <= valid_pipeline[2];
            done <= last_in;
        end
    end

endmodule