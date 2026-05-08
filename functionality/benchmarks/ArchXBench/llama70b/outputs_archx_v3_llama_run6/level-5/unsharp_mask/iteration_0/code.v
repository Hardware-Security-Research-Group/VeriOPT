// Define the Gaussian blur kernel coefficients
parameter KERNEL_SIZE = 3;
parameter KERNEL_COEFFICIENTS = 9'd1;

// Define the parameters for the unsharp mask module
parameter IMG_WIDTH = 256;
parameter IMG_HEIGHT = 256;
parameter PIXEL_W = 8;
parameter GAIN_W = 8;

// Define the unsharp mask module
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

// Step 1: Design the Gaussian Blur Stage (Stencil Stage)
// Implement a 3x3 Gaussian blur kernel using a line buffer-based convolution approach
reg [PIXEL_W-1:0] line_buffer [KERNEL_SIZE-1:0][IMG_WIDTH-1:0];
reg [PIXEL_W-1:0] blurred_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the line buffer
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffer[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Shift the line buffer
        for (int i = KERNEL_SIZE-1; i > 0; i--) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffer[i][j] <= line_buffer[i-1][j];
            end
        end
        // Insert the new pixel into the line buffer
        for (int j = 0; j < IMG_WIDTH; j++) begin
            line_buffer[0][j] <= (j == 0) ? pixel_in : line_buffer[0][j-1];
        end
    end
end
// Compute the blurred pixel using the Gaussian blur kernel
always @(posedge clk or posedge rst) begin
    if (rst) begin
        blurred_pixel <= 0;
    end else if (valid_in) begin
        reg [PIXEL_W-1:0] sum;
        sum <= 0;
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                sum <= sum + line_buffer[i][j];
            end
        end
        blurred_pixel <= sum / (KERNEL_SIZE * KERNEL_SIZE);
    end
end

// Step 2: Design the Pointwise Subtraction Stage
// Compute the high-frequency image by subtracting the blurred image from the original image
reg [PIXEL_W-1:0] high_frequency_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        high_frequency_pixel <= 0;
    end else if (valid_in) begin
        high_frequency_pixel <= pixel_in - blurred_pixel;
    end
end

// Step 3: Design the Pointwise Scaling Stage
// Multiply the high-frequency component by the gain factor
reg [PIXEL_W-1:0] scaled_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        scaled_pixel <= 0;
    end else if (valid_in) begin
        scaled_pixel <= high_frequency_pixel * gain;
    end
end

// Step 4: Design the Reconstruction Stage
// Add the scaled high-frequency signal back to the original image
reg [PIXEL_W-1:0] reconstructed_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        reconstructed_pixel <= 0;
    end else if (valid_in) begin
        reconstructed_pixel <= pixel_in + scaled_pixel;
    end
end

// Step 5: Implement the Pipeline
// Connect the different stages, using handshaking signals (valid/in_ready-style or streaming FIFO) to ensure proper data flow
reg valid_blurred;
reg valid_high_frequency;
reg valid_scaled;
reg valid_reconstructed;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_blurred <= 0;
        valid_high_frequency <= 0;
        valid_scaled <= 0;
        valid_reconstructed <= 0;
    end else begin
        valid_blurred <= valid_in;
        valid_high_frequency <= valid_blurred;
        valid_scaled <= valid_high_frequency;
        valid_reconstructed <= valid_scaled;
    end
end

// Output the reconstructed pixel
assign pixel_out = reconstructed_pixel;
assign valid_out = valid_reconstructed;

endmodule

// Define a helper module for the line buffer
module line_buffer #(
    parameter WIDTH = 8,
    parameter SIZE = 256
) (
    input clk,
    input rst,
    input [WIDTH-1:0] pixel_in,
    input valid_in,
    output [WIDTH-1:0] pixel_out,
    output valid_out
);

reg [WIDTH-1:0] buffer [SIZE-1:0];
reg [WIDTH-1:0] output_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the buffer
        for (int i = 0; i < SIZE; i++) begin
            buffer[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the buffer
        for (int i = SIZE-1; i > 0; i--) begin
            buffer[i] <= buffer[i-1];
        end
        // Insert the new pixel into the buffer
        buffer[0] <= pixel_in;
    end
end
assign output_pixel = buffer[SIZE-1];
assign valid_out = valid_in;
assign pixel_out = output_pixel;

endmodule