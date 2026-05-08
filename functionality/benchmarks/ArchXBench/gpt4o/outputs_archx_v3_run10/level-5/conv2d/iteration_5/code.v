`timescale 1ns/1ps

// Helper macro for clog2 calculation
`define CLOG2(x) (\
    (x <= 2) ? 1 : \
    (x <= 4) ? 2 : \
    (x <= 8) ? 3 : \
    (x <= 16) ? 4 : \
    (x <= 32) ? 5 : \
    (x <= 64) ? 6 : \
    (x <= 128) ? 7 : \
    8)

// Helper module for line buffer
module line_buffer #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] pixel_in,
    output reg [DATA_W-1:0] pixel_out
);

    reg [DATA_W-1:0] buffer [0:IMG_WIDTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            pixel_out <= buffer[IMG_WIDTH-1];
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                buffer[i] <= buffer[i-1];
            end
            buffer[0] <= pixel_in;
        end
    end

endmodule

module conv2d #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W = 4,
    parameter [KERNEL_SIZE*KERNEL_SIZE-1:0] COEFFS = {KERNEL_SIZE*KERNEL_SIZE{1'b0}}
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] pixel_in,
    output reg valid_out,
    output reg [DATA_W+GAIN_W-1:0] pixel_out
);

// Registers and wires for line buffers
reg [DATA_W-1:0] line_buffer_out[KERNEL_SIZE-2:0];
wire [DATA_W-1:0] line_buffer_pixel[KERNEL_SIZE-2:0];

// Registers for pixel shift register
reg [DATA_W-1:0] pixel_shift_register[KERNEL_SIZE-1:0];

// Accumulator for the convolution result
reg [DATA_W+GAIN_W+`CLOG2(KERNEL_SIZE*KERNEL_SIZE)-1:0] accumulator;

// Valid signal pipeline
reg valid_pipeline[KERNEL_SIZE-1:0];

// Padding selection (0: zero-padding, 1: replicate-padding, 2: mirror-padding)
reg [1:0] padding_mode;

// Position tracking for edge detection
reg [`CLOG2(IMG_WIDTH)-1:0] pixel_position;

// Instantiate line buffers
genvar i;
generate
    for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin: LINE_BUFFERS
        line_buffer #(
            .DATA_W(DATA_W),
            .IMG_WIDTH(IMG_WIDTH)
        ) lb (
            .clk(clk),
            .rst(rst),
            .valid_in(valid_in),
            .pixel_in((i == 0) ? pixel_in : line_buffer_out[i-1]),
            .pixel_out(line_buffer_pixel[i])
        );
    end
endgenerate

// Window formation and convolution operation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset pixel shift register and accumulator
        integer j;
        for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
            pixel_shift_register[j] <= 0;
        end
        accumulator <= 0;
        valid_out <= 0;
        for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
            valid_pipeline[j] <= 0;
        end
        pixel_position <= 0;
    end else begin
        // Update pixel position
        if (valid_in) begin
            if (pixel_position == IMG_WIDTH-1) begin
                pixel_position <= 0;
            end else begin
                pixel_position <= pixel_position + 1;
            end
        end

        // Shift pixel shift register
        integer j;
        for (j = KERNEL_SIZE-1; j > 0; j = j - 1) begin
            pixel_shift_register[j] <= pixel_shift_register[j-1];
        end
        pixel_shift_register[0] <= line_buffer_pixel[KERNEL_SIZE-2];

        // Edge Padding Handling
        case (padding_mode)
            2'b00: begin
                // Zero-padding
                // Already handled with zero initialization
            end
            2'b01: begin
                // Replicate-padding
                if (pixel_position < (KERNEL_SIZE-1)/2) begin
                    // At the left edge
                    pixel_shift_register[0] <= pixel_shift_register[1];  // Replicate edge pixel
                end else if (pixel_position >= IMG_WIDTH - (KERNEL_SIZE-1)/2) begin
                    // At the right edge
                    pixel_shift_register[KERNEL_SIZE-1] <= pixel_shift_register[KERNEL_SIZE-2];
                end
            end
            2'b10: begin
                // Mirror-padding
                if (pixel_position < (KERNEL_SIZE-1)/2) begin
                    // At the left edge
                    pixel_shift_register[0] <= pixel_shift_register[KERNEL_SIZE-1];  // Mirror edge pixel
                end else if (pixel_position >= IMG_WIDTH - (KERNEL_SIZE-1)/2) begin
                    // At the right edge
                    pixel_shift_register[KERNEL_SIZE-1] <= pixel_shift_register[0];
                end
            end
        endcase

        // Convolution operation
        accumulator <= 0;
        for (j = 0; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
            accumulator <= accumulator + (pixel_shift_register[j] * COEFFS[j]);
        end

        // Update valid pipeline and output
        valid_pipeline <= {valid_pipeline[KERNEL_SIZE-2:0], valid_in};
        valid_out <= valid_pipeline[KERNEL_SIZE-1];
        pixel_out <= accumulator[DATA_W+GAIN_W-1:0];
    end
end

endmodule