// Step 1: Define the Module and Parameters
module conv2d #(
    parameter DATA_W      = 8,
    parameter IMG_WIDTH   = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W      = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     pixel_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] pixel_out
);

// Step 2: Create Line Buffers and Pixel Shift Register
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1][IMG_WIDTH-1:0];
reg [DATA_W-1:0] pixel_shift_register [KERNEL_SIZE-1:0];

// Initialize line buffers and pixel shift register
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Initialize line buffers and pixel shift register
        for (int i = 0; i < KERNEL_SIZE-1; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 0;
            end
        end
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            pixel_shift_register[i] <= 0;
        end
    end
end

// Step 4: Handle Edge Cases and Padding
reg [DATA_W-1:0] padded_pixel;
reg [1:0] padding_mode; // 0: zero-padding, 1: replicate-padding, 2: mirror-padding

// Handle edge cases and padding
always @(*) begin
    if (valid_in) begin
        // Step 5: Handle zero-padding
        if (padding_mode == 0) begin
            padded_pixel <= pixel_in;
        end
        // Step 6: Handle replicate-padding
        else if (padding_mode == 1) begin
            padded_pixel <= line_buffers[0][0];
        end
        // Step 7: Handle mirror-padding
        else if (padding_mode == 2) begin
            padded_pixel <= pixel_in;
        end
    end else begin
        padded_pixel <= 0;
    end
end

// Step 8: Implement the Convolution as a Matrix-Vector Dot Product
reg [DATA_W+GAIN_W+${clog2(KERNEL_SIZE*KERNEL_SIZE)}-1:0] accumulator;
reg [DATA_W+GAIN_W-1:0] coefficients [KERNEL_SIZE*KERNEL_SIZE-1:0];

// Initialize coefficients
always @(*) begin
    for (int i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
        coefficients[i] <= i % 2; // Example coefficients
    end
end

// Step 9: Implement the Dot-Product Datapath
reg [DATA_W+GAIN_W+${clog2(KERNEL_SIZE*KERNEL_SIZE)}-1:0] dot_product;

// Implement dot-product datapath
always @(posedge clk) begin
    dot_product <= 0;
    for (int i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
        dot_product <= dot_product + (line_buffers[i / KERNEL_SIZE][i % KERNEL_SIZE] * coefficients[i]);
    end
end

// Step 10: Implement the Line-Buffer Generator
reg [IMG_WIDTH-1:0] line_buffer_address;

// Implement line-buffer generator
always @(posedge clk) begin
    if (valid_in) begin
        line_buffer_address <= line_buffer_address + 1;
        if (line_buffer_address == IMG_WIDTH - 1) begin
            line_buffer_address <= 0;
        end
    end
end

// Step 11: Implement the Valid Signal Generation
reg valid_out_reg;

// Generate valid_out signal
always @(posedge clk) begin
    if (valid_in) begin
        valid_out_reg <= 1;
    end else begin
        valid_out_reg <= 0;
    end
end

// Step 12: Implement the Output Pixel Generation
reg [DATA_W+GAIN_W-1:0] pixel_out_reg;

// Generate pixel_out signal
always @(posedge clk) begin
    pixel_out_reg <= dot_product[DATA_W+GAIN_W-1:0];
end

// Step 13: Implement the Reset Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 0;
        pixel_out_reg <= 0;
    end
end

// Assign outputs
assign valid_out = valid_out_reg;
assign pixel_out = pixel_out_reg;

endmodule

// Define a separate module for the line buffer
module line_buffer #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     pixel_in,
    output     [DATA_W-1:0]     line_buffer_out
);
reg [DATA_W-1:0] line_buffer [IMG_WIDTH-1:0];
reg [IMG_WIDTH-1:0] line_buffer_address;

// Step 14: Initialize line buffer
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < IMG_WIDTH; i++) begin
            line_buffer[i] <= 0;
        end
        line_buffer_address <= 0;
    end
end

// Step 15: Implement line-buffer generator
always @(posedge clk) begin
    if (valid_in) begin
        line_buffer[line_buffer_address] <= pixel_in;
        line_buffer_address <= line_buffer_address + 1;
        if (line_buffer_address == IMG_WIDTH - 1) begin
            line_buffer_address <= 0;
        end
    end
end

assign line_buffer_out = line_buffer[line_buffer_address];

endmodule