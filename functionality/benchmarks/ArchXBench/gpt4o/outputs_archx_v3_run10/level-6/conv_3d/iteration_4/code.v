`timescale 1ns/1ns

// Module for 3D Convolution Streaming Accelerator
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
    output reg [DATA_W+4:0] voxel_out, // Corrected width
    output reg valid_out,
    output reg done
);

    // Step 2: Input buffering
    reg [DATA_W-1:0] buffer_line[K3-1:0][W-1:0];
    reg [DATA_W-1:0] buffer_frame[K2-1:0][W-1:0];
    reg [DATA_W-1:0] buffer_depth[K1-1:0][H-1:0][W-1:0];

    integer i, j, k;

    // Step 3: 3D Sliding window formation
    reg [DATA_W-1:0] window[K1-1:0][K2-1:0][K3-1:0];

    // Step 4: Multiplication and Accumulation (MAC)
    reg [DATA_W+4:0] result; // Accumulator for convolution result

    // Step 7: Synchronization and output assignment
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            // Form the 3D window
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        window[i][j][k] <= buffer_depth[i][j][k];
                    end
                end
            end

            // Perform MAC operation
            result <= 0; // Initialize MAC result
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        result <= result + (window[i][j][k] * kernel[(i*K2*K3 + j*K3 + k)*DATA_W +: DATA_W]);
                    end
                end
            end

            // Output generation
            voxel_out <= result; // Assign accumulated result to output
            valid_out <= 1; // Output valid signal

            // Done signal
            if (last_in) begin
                done <= 1;
            end else begin
                done <= 0;
            end
        end else begin
            valid_out <= 0; // Reset valid_out if not valid_in
        end
    end

    // Step 6: Control Logic for buffering
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Reset all buffers using loops for element-wise assignment
            for (i = 0; i < K3; i = i + 1) begin
                for (j = 0; j < W; j = j + 1) begin
                    buffer_line[i][j] <= 0;
                end
            end

            for (i = 0; i < K2; i = i + 1) begin
                for (j = 0; j < W; j = j + 1) begin
                    buffer_frame[i][j] <= 0;
                end
            end

            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < H; j = j + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        buffer_depth[i][j][k] <= 0;
                    end
                end
            end
        end else if (valid_in) begin
            // Fix: Shift data for line buffer using element-wise assignments
            for (j = 0; j < W; j = j + 1) begin
                for (i = 0; i < K3-1; i = i + 1) begin
                    buffer_line[i][j] <= buffer_line[i+1][j];
                end
                buffer_line[K3-1][j] <= voxel_in;
            end

            // Fix: Shift data for frame buffer using element-wise assignments
            for (j = 0; j < W; j = j + 1) begin
                for (i = 0; i < K2-1; i = i + 1) begin
                    buffer_frame[i][j] <= buffer_frame[i+1][j];
                end
                buffer_frame[K2-1][j] <= buffer_line[K3-1][j];
            end

            // Fix: Shift data for depth buffer using element-wise assignments
            for (j = 0; j < H; j = j + 1) begin
                for (i = 0; i < K1-1; i = i + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        buffer_depth[i][j][k] <= buffer_depth[i+1][j][k];
                    end
                end
                for (k = 0; k < W; k = k + 1) begin
                    buffer_depth[K1-1][j][k] <= buffer_frame[K2-1][j];
                end
            end
        end
    end

endmodule