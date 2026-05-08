`timescale 1ns/1ns

// Parameterizable dual-port RAM for line buffer
module line_buffer #(parameter WIDTH = 8, parameter DEPTH = 256)(
    input clk,
    input [WIDTH-1:0] data_in,
    input write_enable,
    input [$clog2(DEPTH)-1:0] write_addr,
    input [$clog2(DEPTH)-1:0] read_addr,
    output reg [WIDTH-1:0] data_out
);
    reg [WIDTH-1:0] RAM [0:DEPTH-1];
    
    always @(posedge clk) begin
        if (write_enable)
            RAM[write_addr] <= data_in;
        data_out <= RAM[read_addr];
    end
endmodule

// Unsharp Mask Image Processing Pipeline
module unsharp_mask #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [GAIN_W-1:0] gain,
    output reg [PIXEL_W-1:0] pixel_out,
    output reg valid_out
);

    // Step 2: Stencil Stage - Gaussian Blur
    reg [PIXEL_W-1:0] line_buf1 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buf2 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buf3 [0:IMG_WIDTH-1];

    reg [PIXEL_W-1:0] blurred_pixel;
    reg stencil_valid;

    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_buf1[i] <= 0;
                line_buf2[i] <= 0;
                line_buf3[i] <= 0;
            end
            stencil_valid <= 0;
        end else if (valid_in) begin
            // Shift line buffers
            for (i = 1; i < IMG_WIDTH; i = i + 1) begin
                line_buf1[i] <= line_buf1[i-1];
                line_buf2[i] <= line_buf2[i-1];
                line_buf3[i] <= line_buf3[i-1];
            end
            line_buf1[0] <= pixel_in;
            line_buf2[0] <= line_buf1[IMG_WIDTH-1];
            line_buf3[0] <= line_buf2[IMG_WIDTH-1];
            
            // Apply a simple 3x3 mean filter for Gaussian blur
            blurred_pixel <= (line_buf3[1] + line_buf3[0] + line_buf3[2] +
                              line_buf2[1] + line_buf2[0] + line_buf2[2] +
                              line_buf1[1] + line_buf1[0] + line_buf1[2]) / 9;
            stencil_valid <= 1;
        end
    end

    // Step 3: Pointwise Subtraction
    reg [PIXEL_W-1:0] high_freq_pixel;
    reg subtract_valid;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            high_freq_pixel <= 0;
            subtract_valid <= 0;
        end else if (stencil_valid) begin
            high_freq_pixel <= pixel_in - blurred_pixel;
            subtract_valid <= 1;
        end
    end

    // Step 4: Pointwise Scaling
    reg [PIXEL_W-1:0] scaled_pixel;
    reg scale_valid;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            scaled_pixel <= 0;
            scale_valid <= 0;
        end else if (subtract_valid) begin
            scaled_pixel <= high_freq_pixel * gain;
            scale_valid <= 1;
        end
    end

    // Step 5: Reconstruction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pixel_out <= 0;
            valid_out <= 0;
        end else if (scale_valid) begin
            pixel_out <= pixel_in + scaled_pixel;
            if (pixel_out > 8'hFF) pixel_out <= 8'hFF; // Clamping
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule