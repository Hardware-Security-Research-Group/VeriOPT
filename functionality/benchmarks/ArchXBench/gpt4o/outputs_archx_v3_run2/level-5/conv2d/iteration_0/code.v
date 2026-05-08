`timescale 1ns/1ns

// Define the dual-port RAM module for line buffers
module dual_port_RAM #(parameter DEPTH = 64, parameter WIDTH = 8) (
    input clk,
    input we,
    input [$clog2(DEPTH)-1:0] addr,
    input [WIDTH-1:0] din,
    output reg [WIDTH-1:0] dout
);
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    always @(posedge clk) begin
        if (we) 
            RAM_MEM[addr] <= din;
        dout <= RAM_MEM[addr];
    end
endmodule

// Main conv2d module
module conv2d #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W = 4
)(
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] pixel_in,
    output reg valid_out,
    output reg [DATA_W+GAIN_W-1:0] pixel_out
);

    // Define parameters and internal variables
    localparam HALF_KERNEL = (KERNEL_SIZE-1)/2;
    localparam ADDR_WIDTH = $clog2(IMG_WIDTH);
    integer i, j;

    // Step 1: Instantiate line buffers
    reg [DATA_W-1:0] line_buffers [0:KERNEL_SIZE-2][0:IMG_WIDTH-1];
    reg [DATA_W-1:0] window [0:KERNEL_SIZE-1][0:KERNEL_SIZE-1];
    
    // Step 2: Define coefficients storage
    reg [DATA_W-1:0] coeffs [0:KERNEL_SIZE*KERNEL_SIZE-1];

    // Step 3: Define accumulator
    reg [DATA_W+GAIN_W+$clog2(KERNEL_SIZE*KERNEL_SIZE)-1:0] accumulator;

    // Step 4: Handle edge cases and padding
    reg [$clog2(KERNEL_SIZE*KERNEL_SIZE)-1:0] valid_count;
    reg [ADDR_WIDTH-1:0] pixel_count;
    
    // Initialize coefficients (example for 3x3)
    initial begin
        coeffs[0] = 1; coeffs[1] = 2; coeffs[2] = 1;
        coeffs[3] = 2; coeffs[4] = 4; coeffs[5] = 2;
        coeffs[6] = 1; coeffs[7] = 2; coeffs[8] = 1;
    end

    // Step 5: Shift registers for window assembly
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            valid_count <= 0;
            pixel_count <= 0;
        end else if (valid_in) begin
            // Shift data in line buffers
            for (i = 0; i < KERNEL_SIZE-2; i = i + 1)
                for (j = 0; j < IMG_WIDTH; j = j + 1)
                    line_buffers[i][j] <= (j == 0) ? (i == 0 ? pixel_in : line_buffers[i-1][IMG_WIDTH-1]) : line_buffers[i][j-1];
            
            // Load current window
            for (i = 0; i < KERNEL_SIZE-1; i = i + 1)
                for (j = 0; j < KERNEL_SIZE-1; j = j + 1)
                    window[i][j] <= (i == 0) ? ((j == 0) ? pixel_in : window[i][j-1]) : line_buffers[i-1][j];
            
            // Step 6: Accumulate and compute convolution
            if (valid_count >= KERNEL_SIZE*KERNEL_SIZE-1) begin
                accumulator = 0;
                for (i = 0; i < KERNEL_SIZE; i = i + 1)
                    for (j = 0; j < KERNEL_SIZE; j = j + 1)
                        accumulator = accumulator + window[i][j] * coeffs[i*KERNEL_SIZE + j];
                
                pixel_out <= accumulator[DATA_W + GAIN_W-1:0];
                valid_out <= 1;
            end else begin
                valid_out <= 0;
            end
            
            // Update valid_count and pixel_count
            valid_count <= valid_count + 1;
            pixel_count <= (pixel_count == IMG_WIDTH-1) ? 0 : pixel_count + 1;
        end else begin
            valid_out <= 0;
        end
    end
endmodule