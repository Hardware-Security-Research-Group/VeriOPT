`timescale 1ns / 1ps

// Top-level module for the 3D convolution streaming accelerator
module conv3d #(
    parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8 // Bit-width of input/output voxels
) (
    input clk,                  // Clock signal
    input rst,                  // Active-high reset
    input [DATA_W-1:0] voxel_in, // Input 3D voxel stream (flattened)
    input valid_in,             // Input valid signal
    input [K1*K2*K3*DATA_W-1:0] kernel, // Flattened 3D kernel coefficients
    input last_in,              // End-of-volume marker
    output reg [DATA_W+4:0] voxel_out, // Output voxel after convolution
    output reg valid_out,       // Output valid signal
    output reg done             // End-of-volume signal
);

    // Calculate the log base 2 of kernel width for output width
    localparam LOG_KW = 5; // Assume maximum kernel size 5x5x5 for example

    // Declare registers for buffering
    reg [DATA_W-1:0] line_buffer [0:K2-1][0:W-1]; // Line buffer for rows
    reg [DATA_W-1:0] frame_buffer [0:K1-1][0:H-1][0:W-1]; // Frame buffer for slices
    reg [DATA_W-1:0] depth_buffer [0:D-1][0:H-1][0:W-1]; // Depth buffer for temporal storage

    // Registers to hold the current 3D window
    reg [DATA_W-1:0] window[K1-1:0][K2-1:0][K3-1:0];

    // Registers for multiply-accumulate operations
    reg [DATA_W+LOG_KW-1:0] mac_acc[K1-1:0][K2-1:0];

    // Control signals
    reg [DATA_W+LOG_KW-1:0] final_accum;
    integer i, j, k, x, y, z;

    // Ensure reset logic is correctly implemented
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all the buffers and controls
            valid_out <= 0;
            done <= 0;
            voxel_out <= 0;
            final_accum <= 0;
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        window[i][j][k] <= 0;
                    end
                end
            end
        end else if (valid_in) begin
            // Shift in new voxel
            for (i = 0; i < K2; i = i + 1) begin
                for (j = 0; j < W-1; j = j + 1) begin
                    line_buffer[i][j] <= line_buffer[i][j+1];
                end
                line_buffer[i][W-1] <= voxel_in;
            end
            for (i = 0; i < K1-1; i = i + 1) begin
                for (j = 0; j < H; j = j + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        frame_buffer[i][j][k] <= frame_buffer[i+1][j][k];
                    end
                end
            end
            for (j = 0; j < H; j = j + 1) begin
                for (k = 0; k < W; k = k + 1) begin
                    frame_buffer[K1-1][j][k] <= line_buffer[j][k];
                end
            end

            // Depth Buffer Update for temporal storage
            for (i = 0; i < D-1; i = i + 1) begin
                for (j = 0; j < H; j = j + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        depth_buffer[i][j][k] <= depth_buffer[i+1][j][k];
                    end
                end
            end
            for (j = 0; j < H; j = j + 1) begin
                for (k = 0; k < W; k = k + 1) begin
                    depth_buffer[D-1][j][k] <= frame_buffer[K1-1][j][k];
                end
            end

            // Step 3: MAC operations
            // - Multiply each voxel in the window with the corresponding kernel weight.
            // - Accumulate the results.
            final_accum = 0;
            for (x = 0; x < K1; x = x + 1) begin
                for (y = 0; y < K2; y = y + 1) begin
                    for (z = 0; z < K3; z = z + 1) begin
                        window[x][y][z] = depth_buffer[x][y][z];
                        // Multiply-Accumulate Operation
                        mac_acc[x][y] = window[x][y][z] * kernel[(x*K2*K3+y*K3+z)*DATA_W+:DATA_W];
                        final_accum = final_accum + mac_acc[x][y];
                    end
                end
            end

            // Step 4: Output Generation
            // - Generate valid output and done signal.
            voxel_out <= final_accum;
            valid_out <= 1;
            if (last_in) begin
                done <= 1;
            end
        end else begin
            // If not valid input, propagate invalid state
            valid_out <= 0;
            done <= 0;
        end
    end

    // Add debugging statements to trace key signals
    // Ensure that we can track the flow of data
    always @(posedge clk) begin
        if (valid_out) begin
            $display("voxel_out: %d, final_accum: %d", voxel_out, final_accum);
        end
    end

endmodule