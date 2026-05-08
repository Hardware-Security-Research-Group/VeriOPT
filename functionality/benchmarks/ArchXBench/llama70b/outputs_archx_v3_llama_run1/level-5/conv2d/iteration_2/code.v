// Step 1: Define the module and parameters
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

// Step 2: Implement the line buffers
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-2:0][IMG_WIDTH-1:0];
integer i, j;

// Step 3: Implement the pixel shift register
reg [DATA_W-1:0] pixel_shift_register [KERNEL_SIZE-1:0];

// Step 4: Implement the convolution logic
reg [KERNEL_SIZE*KERNEL_SIZE-1:0] coeffs;
reg [DATA_W+GAIN_W+2-1:0] convolution_result;

// Step 5: Implement the padding logic
// Fix: Renamed padded_pixels to padded_pixels_out to avoid conflict with padded_pixels module
reg [DATA_W-1:0] padded_pixels_out [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];

// Step 6: Implement the valid signal logic
reg valid_out_reg;

// Step 7: Implement the output logic
reg [DATA_W+GAIN_W-1:0] pixel_out_reg;

// Step 8: Implement the reset logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the line buffers
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 0;
            end
        end
        // Reset the pixel shift register
        for (i = 0; i < KERNEL_SIZE; i++) begin
            pixel_shift_register[i] <= 0;
        end
        // Reset the convolution result
        convolution_result <= 0;
        // Reset the valid out signal
        valid_out_reg <= 0;
        // Reset the output pixel
        pixel_out_reg <= 0;
        // Reset the coefficients
        for (i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
            coeffs[i] <= 0;
        end
    end else begin
        // Update the line buffers
        for (i = KERNEL_SIZE-2; i > 0; i--) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= line_buffers[i-1][j];
            end
        end
        // Update the first line buffer
        for (j = IMG_WIDTH-1; j > 0; j--) begin
            line_buffers[0][j] <= line_buffers[0][j-1];
        end
        // Update the first pixel of the first line buffer
        line_buffers[0][0] <= pixel_in;
        // Update the pixel shift register
        for (i = KERNEL_SIZE-1; i > 0; i--) begin
            pixel_shift_register[i] <= pixel_shift_register[i-1];
        end
        // Update the first pixel of the pixel shift register
        pixel_shift_register[0] <= pixel_in;
        // Convolve the pixels
        convolution_result <= 0;
        for (i = 0; i < KERNEL_SIZE; i++) begin
            for (j = 0; j < KERNEL_SIZE; j++) begin
                convolution_result <= convolution_result + coeffs[i*KERNEL_SIZE+j] * padded_pixels_out[i][j];
            end
        end
        // Set the valid out signal
        valid_out_reg <= valid_in;
        // Set the output pixel
        pixel_out_reg <= convolution_result;
    end
end

// Step 9: Implement the clock logic
always @(posedge clk) begin
    // Update the coefficients
    for (i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
        coeffs[i] <= i; // Initialize coefficients with values from 0 to KERNEL_SIZE*KERNEL_SIZE-1
    end
end

// Instantiate the padded pixels module
// Fix: Connect clk to the padded_pixels module
padded_pixels #(
    .DATA_W(DATA_W),
    .IMG_WIDTH(IMG_WIDTH),
    .KERNEL_SIZE(KERNEL_SIZE)
) padded_pixels_instance (
    .clk(clk), // Connect clk to the padded_pixels module
    .pixel_in(pixel_in),
    .line_buffers(line_buffers),
    .padded_pixels_out(padded_pixels_out)
);

assign valid_out = valid_out_reg;
assign pixel_out = pixel_out_reg;

endmodule

// Helper module to generate the padded pixels
module padded_pixels #(
    parameter DATA_W      = 8,
    parameter IMG_WIDTH   = 64,
    parameter KERNEL_SIZE = 3
) (
    input                       clk, // Add clk as an input
    input [DATA_W-1:0] pixel_in,
    input [DATA_W-1:0] line_buffers [KERNEL_SIZE-2:0][IMG_WIDTH-1:0],
    output [DATA_W-1:0] padded_pixels_out [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0]
);

reg [DATA_W-1:0] padded_pixels_reg [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
integer i, j;

always @(posedge clk) begin
    // Generate the padded pixels
    for (i = 0; i < KERNEL_SIZE; i++) begin
        for (j = 0; j < KERNEL_SIZE; j++) begin
            if (i < KERNEL_SIZE/2 || j < KERNEL_SIZE/2) begin
                // Handle the edges of the image
                if (i < KERNEL_SIZE/2) begin
                    padded_pixels_reg[i][j] <= 0; // Zero-padding
                end else if (j < KERNEL_SIZE/2) begin
                    padded_pixels_reg[i][j] <= 0; // Zero-padding
                end else begin
                    // Use the line buffers to generate the padded pixels
                    padded_pixels_reg[i][j] <= line_buffers[i-1][j-1];
                end
            end else begin
                // Use the line buffers to generate the padded pixels
                padded_pixels_reg[i][j] <= line_buffers[i-1][j-1];
            end
        end
    end
end

assign padded_pixels_out = padded_pixels_reg;

endmodule