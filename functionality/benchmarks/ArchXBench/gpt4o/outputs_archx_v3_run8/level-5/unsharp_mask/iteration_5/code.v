module line_buffer #(parameter IMG_WIDTH = 256, parameter PIXEL_W = 8) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] line_0_out,
    output reg [PIXEL_W-1:0] line_1_out,
    output reg [PIXEL_W-1:0] line_2_out
);
    // Internal memory to hold a line of pixels
    reg [PIXEL_W-1:0] line_buffer_0 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buffer_1 [0:IMG_WIDTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Resetting buffers and outputs
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_buffer_0[i] <= 0;
                line_buffer_1[i] <= 0;
            end
            line_0_out <= 0;
            line_1_out <= 0;
            line_2_out <= 0;
        end else if (valid_in) begin
            // Output the current last value of each line buffer
            line_0_out <= line_buffer_0[IMG_WIDTH-1];
            line_1_out <= line_buffer_1[IMG_WIDTH-1];
            line_2_out <= pixel_in;
            
            // Shift pixels through the line buffer
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                line_buffer_0[i] <= line_buffer_0[i-1];
                line_buffer_1[i] <= line_buffer_1[i-1];
            end
            line_buffer_0[0] <= pixel_in;
            line_buffer_1[0] <= line_buffer_0[IMG_WIDTH-1];
        end
    end
endmodule

module gaussian_blur #(parameter PIXEL_W = 8) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] line_0,
    input [PIXEL_W-1:0] line_1,
    input [PIXEL_W-1:0] line_2,
    input valid_in,
    output reg [PIXEL_W-1:0] blurred_pixel_out,
    output reg valid_out
);
    // Initialize GAUSS_KERNEL array using individual assignments
    localparam [7:0] GAUSS_KERNEL_0 = 8'd1;
    localparam [7:0] GAUSS_KERNEL_1 = 8'd2;
    localparam [7:0] GAUSS_KERNEL_2 = 8'd1;
    localparam [7:0] GAUSS_KERNEL_3 = 8'd2;
    localparam [7:0] GAUSS_KERNEL_4 = 8'd4;
    localparam [7:0] GAUSS_KERNEL_5 = 8'd2;
    localparam [7:0] GAUSS_KERNEL_6 = 8'd1;
    localparam [7:0] GAUSS_KERNEL_7 = 8'd2;
    localparam [7:0] GAUSS_KERNEL_8 = 8'd1;

    reg [PIXEL_W-1:0] window[0:8];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset window and output
            valid_out <= 0;
            blurred_pixel_out <= 0;
            for (i = 0; i < 9; i = i + 1) begin
                window[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift pixels into the window
            window[0] <= line_0;
            window[1] <= line_1;
            window[2] <= line_2;
            window[3] <= window[0];
            window[4] <= window[1];
            window[5] <= window[2];
            window[6] <= window[3];
            window[7] <= window[4];
            window[8] <= window[5];

            // Convolve the window with the Gaussian kernel
            integer sum = 0;
            sum = sum + window[0] * GAUSS_KERNEL_0;
            sum = sum + window[1] * GAUSS_KERNEL_1;
            sum = sum + window[2] * GAUSS_KERNEL_2;
            sum = sum + window[3] * GAUSS_KERNEL_3;
            sum = sum + window[4] * GAUSS_KERNEL_4;
            sum = sum + window[5] * GAUSS_KERNEL_5;
            sum = sum + window[6] * GAUSS_KERNEL_6;
            sum = sum + window[7] * GAUSS_KERNEL_7;
            sum = sum + window[8] * GAUSS_KERNEL_8;

            // Ensure sum is clamped within 8-bit range
            if (sum > 255) sum = 255;
            else if (sum < 0) sum = 0;
            blurred_pixel_out <= sum >> 4; // Normalize by dividing by 16

            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
endmodule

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

    // Intermediate signals for line buffering and convolution
    wire [PIXEL_W-1:0] line_0, line_1, line_2;
    wire [PIXEL_W-1:0] blurred_pixel;
    wire blur_valid_out;

    // Instantiate the line buffer
    line_buffer #(
        .IMG_WIDTH(IMG_WIDTH),
        .PIXEL_W(PIXEL_W)
    ) line_buffer_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .line_0_out(line_0),
        .line_1_out(line_1),
        .line_2_out(line_2)
    );

    // Instantiate the Gaussian blur module
    gaussian_blur #(
        .PIXEL_W(PIXEL_W)
    ) gaussian_blur_inst (
        .clk(clk),
        .rst(rst),
        .line_0(line_0),
        .line_1(line_1),
        .line_2(line_2),
        .valid_in(valid_in),
        .blurred_pixel_out(blurred_pixel),
        .valid_out(blur_valid_out)
    );

    reg signed [PIXEL_W:0] high_freq_component;
    reg signed [PIXEL_W:0] scaled_high_freq;
    reg signed [PIXEL_W:0] sharpened_pixel;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            high_freq_component <= 0;
            scaled_high_freq <= 0;
            sharpened_pixel <= 0;
            pixel_out <= 0;
            valid_out <= 0;
        end else if (blur_valid_out) begin
            // Compute high-frequency component
            high_freq_component <= pixel_in - blurred_pixel;

            // Scale high-frequency component by gain
            // Ensure the arithmetic shift is correctly used for signed scaling
            scaled_high_freq <= (high_freq_component * gain) >>> 8;

            // Add scaled high-frequency component back to original
            sharpened_pixel <= pixel_in + scaled_high_freq;

            // Fix: Correct the clamping logic for 8-bit range
            // Ensure that clamping logic is correctly structured
            if (sharpened_pixel > 255)
                pixel_out <= 8'd255; // Using explicit 8-bit constant
            else if (sharpened_pixel < 0)
                pixel_out <= 8'd0;   // Using explicit 8-bit constant
            else
                pixel_out <= sharpened_pixel[PIXEL_W-1:0];

            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule