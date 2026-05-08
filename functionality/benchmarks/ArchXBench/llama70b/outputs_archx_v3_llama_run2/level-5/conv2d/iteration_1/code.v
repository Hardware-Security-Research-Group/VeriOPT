// Step 1: Define the parameters and constants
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

// Step 2: Design the line buffer generator
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1][IMG_WIDTH-1:0];
integer i, j;
always @(posedge clk or negedge rst) begin
    // Step 2: Line buffer generator
    if (!rst) begin
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Shift line buffers
        for (i = KERNEL_SIZE-2; i >= 0; i--) begin
            for (j = IMG_WIDTH-1; j >= 0; j--) begin
                line_buffers[i][j] <= line_buffers[i+1][j];
            end
        end
        // Update the last line buffer
        for (j = IMG_WIDTH-1; j >= 1; j--) begin
            line_buffers[KERNEL_SIZE-1][j] <= line_buffers[KERNEL_SIZE-1][j-1];
        end
        line_buffers[KERNEL_SIZE-1][0] <= pixel_in;
    end
end

// Step 3: Design the pixel shift register
reg [DATA_W-1:0] pixel_shift_register [KERNEL_SIZE-1:0];
always @(posedge clk or negedge rst) begin
    // Step 3: Pixel shift register
    if (!rst) begin
        for (i = 0; i < KERNEL_SIZE; i++) begin
            pixel_shift_register[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift pixel shift register
        for (i = KERNEL_SIZE-1; i >= 1; i--) begin
            pixel_shift_register[i] <= pixel_shift_register[i-1];
        end
        pixel_shift_register[0] <= pixel_in;
    end
end

// Step 4: Implement the convolution as a matrix-vector dot product
reg [DATA_W+GAIN_W+3:0] accumulator;
integer k, l;
reg [DATA_W-1:0] coefficients [KERNEL_SIZE][KERNEL_SIZE];
// Fix 1: Initialize coefficients
always @(posedge clk or negedge rst) begin
    // Step 4: Convolution as a matrix-vector dot product
    if (!rst) begin
        for (k = 0; k < KERNEL_SIZE; k++) begin
            for (l = 0; l < KERNEL_SIZE; l++) begin
                coefficients[k][l] <= (k == l) ? 8'd1 : 8'd0; // Example coefficients
            end
        end
    end
end
always @(posedge clk or negedge rst) begin
    // Step 4: Convolution as a matrix-vector dot product
    if (!rst) begin
        accumulator <= 0;
    end else if (valid_in) begin
        // Reset accumulator
        accumulator <= 0;
        // Perform dot product
        for (k = 0; k < KERNEL_SIZE; k++) begin
            for (l = 0; l < KERNEL_SIZE; l++) begin
                // Get the coefficient
                // Fix 2: Declare and initialize coeff
                reg [DATA_W-1:0] coeff = coefficients[k][l];
                // Get the pixel value
                reg [DATA_W-1:0] pixel;
                if (k < (KERNEL_SIZE-1)/2) begin
                    // Get the pixel from the line buffer
                    pixel = line_buffers[k][l];
                end else if (k == (KERNEL_SIZE-1)/2) begin
                    // Get the pixel from the pixel shift register
                    pixel = pixel_shift_register[l];
                end else begin
                    // Get the pixel from the line buffer
                    pixel = line_buffers[k-1][l];
                end
                // Accumulate the product
                accumulator <= accumulator + (pixel * coeff);
            end
        end
    end
end

// Step 5: Accumulate the results
reg [DATA_W+GAIN_W-1:0] result;
always @(posedge clk or negedge rst) begin
    // Step 5: Accumulate the results
    if (!rst) begin
        result <= 0;
    end else if (valid_in) begin
        // Assign the result
        result <= accumulator[DATA_W+GAIN_W-1:0];
    end
end

// Step 6: Handle padding
reg [DATA_W-1:0] padded_pixel;
always @(posedge clk or negedge rst) begin
    // Step 6: Handle padding
    if (!rst) begin
        padded_pixel <= 0;
    end else if (valid_in) begin
        // Check if the pixel is at the edge of the image
        if ((line_buffers[0][0] == 0) || (line_buffers[KERNEL_SIZE-2][IMG_WIDTH-1] == 0)) begin
            // Pad the pixel with zeros
            padded_pixel <= 0;
        end else begin
            // Use the original pixel
            padded_pixel <= pixel_in;
        end
    end
end

// Step 7: Implement image-width parameterization
reg [DATA_W-1:0] image_width_pixel;
always @(posedge clk or negedge rst) begin
    // Step 7: Implement image-width parameterization
    if (!rst) begin
        image_width_pixel <= 0;
    end else if (valid_in) begin
        // Check if the pixel is at the edge of the image width
        if ((line_buffers[0][0] == 0) || (line_buffers[KERNEL_SIZE-2][IMG_WIDTH-1] == 0)) begin
            // Pad the pixel with zeros
            image_width_pixel <= 0;
        end else begin
            // Use the original pixel
            image_width_pixel <= pixel_in;
        end
    end
end

// Step 8: Implement the output valid signal
reg valid_out_reg;
always @(posedge clk or negedge rst) begin
    // Step 8: Output valid signal
    if (!rst) begin
        valid_out_reg <= 0;
    end else if (valid_in) begin
        // Assign the output valid signal
        valid_out_reg <= 1;
    end
end
assign valid_out = valid_out_reg;

// Step 9: Implement the output pixel signal
assign pixel_out = result;

// Step 10: Test and verify the design
// Not implemented in this code, should be done using a testbench

endmodule