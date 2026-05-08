`timescale 1ns/1ps

// Top-level module for the 3D Convolution Streaming Accelerator
module conv3d #(
    parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8, // Bit-width of input/output voxels
    parameter STRIDE = 1, // Stride for convolution
    parameter PADDING = 0 // Padding for convolution
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output reg [DATA_W+4:0] voxel_out, // Assume LOG_KW is 4 for simplicity
    output reg valid_out,
    output reg done
);

    // Intermediate buffers for data
    reg [DATA_W-1:0] line_buffer[0:K2-1][0:W-1 + 2*PADDING];
    reg [DATA_W-1:0] frame_buffer[0:K1-1][0:H-1 + 2*PADDING][0:W-1 + 2*PADDING];

    // Registers for MAC operations
    reg [DATA_W+4:0] mac_result;
    reg [DATA_W-1:0] kernel_reg[K1-1:0][K2-1:0][K3-1:0];

    // Convert kernel weights to 3D array for easy access
    integer i, j, k;
    always @(*) begin
        for (i = 0; i < K1; i = i + 1) begin
            for (j = 0; j < K2; j = j + 1) begin
                for (k = 0; k < K3; k = k + 1) begin
                    kernel_reg[i][j][k] <= kernel[((i*K2*K3 + j*K3 + k) * DATA_W) +: DATA_W];
                end
            end
        end
    end

    // Control variables for stride management
    integer str_i, str_j, str_k;

    // Initialize and manage buffers and stride logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix 1: Comprehensive reset logic for internal states and buffers
            valid_out <= 0;
            done <= 0;
            mac_result <= 0;
            str_i <= 0; str_j <= 0; str_k <= 0; // Reset stride tracking
            for (i = 0; i < K2; i = i + 1) begin
                for (j = 0; j < W + 2*PADDING; j = j + 1) begin
                    line_buffer[i][j] <= 0;
                end
            end
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < H + 2*PADDING; j = j + 1) begin
                    for (k = 0; k < W + 2*PADDING; k = k + 1) begin
                        frame_buffer[i][j][k] <= 0;
                    end
                end
            end
        end else if (valid_in) begin
            // Shift data into buffers with padding handling
            for (i = 0; i < K2; i = i + 1) begin
                line_buffer[i][0 + PADDING] <= voxel_in;
                for (j = 1; j < W + 2*PADDING; j = j + 1) begin
                    line_buffer[i][j] <= line_buffer[i][j-1];
                end
            end
            
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < H + 2*PADDING; j = j + 1) begin
                    for (k = 0; k < W + 2*PADDING; k = k + 1) begin
                        frame_buffer[i][j][k] <= (i == 0) ? line_buffer[j][k] : frame_buffer[i-1][j][k];
                    end
                end
            end
            
            // Perform MAC operations
            mac_result <= 0; // Reset MAC result
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        mac_result <= mac_result + frame_buffer[i][j][k] * kernel_reg[i][j][k];
                    end
                end
            end

            // Fix 2: Implement stride handling logic with proper increment
            if ((str_i % STRIDE == 0) && (str_j % STRIDE == 0) && (str_k % STRIDE == 0)) begin
                voxel_out <= mac_result;
                valid_out <= 1;
                // Proper stride management across input dimensions
                if (str_k + STRIDE < W + 2*PADDING) begin
                    str_k = str_k + STRIDE;
                end else begin
                    str_k = 0;
                    if (str_j + STRIDE < H + 2*PADDING) begin
                        str_j = str_j + STRIDE;
                    end else begin
                        str_j = 0;
                        if (str_i + STRIDE < D + 2*PADDING) begin
                            str_i = str_i + STRIDE;
                        end else begin
                            str_i = 0;
                        end
                    end
                end
            end else begin
                valid_out <= 0;
            end
            
            if (last_in) begin
                done <= 1;
            end else begin
                done <= 0;
            end
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

endmodule