module line_buffer #(parameter IMG_WIDTH = 256, parameter PIXEL_W = 8, parameter KERNEL_SIZE = 3)(
    input clk,
    input rst,
    input valid_in,
    input [PIXEL_W-1:0] pixel_in,
    output reg [PIXEL_W-1:0] window[KERNEL_SIZE-1:0][KERNEL_SIZE-1:0],
    output reg valid_out
);
    // Internal line buffers
    reg [PIXEL_W-1:0] line_buf[KERNEL_SIZE-2:0][IMG_WIDTH-1:0];

    integer i, j;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset line buffers and window to zero
            for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin
                for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                    line_buf[i][j] <= 0;
                end
            end
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                    window[i][j] <= 0;
                end
            end
            valid_out <= 0;
        end else if (valid_in) begin
            // Shift values in line buffers
            for (i = KERNEL_SIZE-2; i > 0; i = i - 1) begin
                for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                    line_buf[i][j] <= line_buf[i-1][j];
                end
            end
            for (j = IMG_WIDTH-1; j > 0; j = j - 1) begin
                line_buf[0][j] <= line_buf[0][j-1];
            end
            line_buf[0][0] <= pixel_in;

            // Fill window for convolution by assigning each element individually
            for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin
                for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                    window[i][j] <= line_buf[i][IMG_WIDTH-j-1];
                end
            end
            // Add current pixel to window
            window[KERNEL_SIZE-1][0] <= pixel_in;
            for (j = 1; j < KERNEL_SIZE; j = j + 1) begin
                window[KERNEL_SIZE-1][j] <= window[KERNEL_SIZE-1][j-1];
            end

            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
endmodule

module gaussian_blur #(parameter PIXEL_W = 8, parameter KERNEL_SIZE = 3)(
    input clk,
    input rst,
    input valid_in,
    input [PIXEL_W-1:0] window[KERNEL_SIZE-1:0][KERNEL_SIZE-1:0],
    output reg [PIXEL_W-1:0] blurred_pixel,
    output reg valid_out
);
    // Fixed Gaussian kernel coefficients for 3x3
    reg [3:0] kernel[KERNEL_SIZE-1:0][KERNEL_SIZE-1:0] = '{
        '{1, 2, 1},
        '{2, 4, 2},
        '{1, 2, 1}
    };
    integer sum, i, j;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            blurred_pixel <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            sum = 0;
            // Convolution operation
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                    sum = sum + window[i][j] * kernel[i][j];
                end
            end
            // Normalize the sum for 3x3 kernel
            blurred_pixel <= sum >> 4;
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
    output [PIXEL_W-1:0] pixel_out,
    output valid_out
);

    // Intermediate signals
    wire [PIXEL_W-1:0] window[2:0][2:0];
    wire valid_blur;
    wire [PIXEL_W-1:0] blurred_pixel;
    reg [PIXEL_W-1:0] high_freq;
    reg [PIXEL_W-1:0] scaled_high_freq;
    reg [PIXEL_W-1:0] final_pixel;
    reg valid_subtract, valid_scale, valid_reconstruct;

    // Stage 1: Gaussian Blur
    line_buffer #(.IMG_WIDTH(IMG_WIDTH), .PIXEL_W(PIXEL_W)) line_buf (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .pixel_in(pixel_in),
        .window(window),
        .valid_out(valid_blur)
    );

    gaussian_blur #(.PIXEL_W(PIXEL_W)) gauss_blur (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_blur),
        .window(window),
        .blurred_pixel(blurred_pixel),
        .valid_out(valid_subtract)
    );

    // Stage 2: Compute High-Frequency Components
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            high_freq <= 0;
            valid_scale <= 0;
        end else if (valid_subtract) begin
            high_freq <= pixel_in - blurred_pixel;
            valid_scale <= 1;
        end else begin
            valid_scale <= 0;
        end
    end

    // Stage 3: Amplify High-Frequency Components
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            scaled_high_freq <= 0;
            valid_reconstruct <= 0;
        end else if (valid_scale) begin
            scaled_high_freq <= (high_freq * gain) >> GAIN_W;
            valid_reconstruct <= 1;
        end else begin
            valid_reconstruct <= 0;
        end
    end

    // Stage 4: Reconstruction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_pixel <= 0;
        end else if (valid_reconstruct) begin
            final_pixel <= pixel_in + scaled_high_freq;
            if (final_pixel > 255) final_pixel <= 255; // Clamp to max 8-bit value
            else if (final_pixel < 0) final_pixel <= 0; // Clamp to min 8-bit value
        end
    end

    assign pixel_out = final_pixel;
    assign valid_out = valid_reconstruct;

endmodule