// Step 1: Define parameters and module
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

// Step 2: Line Buffer Generation
// Generate line buffers to store (KERNEL_SIZE-1) lines of pixels
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1][IMG_WIDTH-1:0];
integer i, j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize line buffers to zero
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Shift pixels into line buffers
        for (i = 0; i < KERNEL_SIZE-2; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= line_buffers[i+1][j];
            end
        end
        for (j = 1; j < IMG_WIDTH; j++) begin
            line_buffers[KERNEL_SIZE-2][j-1] <= line_buffers[KERNEL_SIZE-2][j];
        end
        line_buffers[KERNEL_SIZE-2][IMG_WIDTH-1] <= pixel_in;
    end
end

// Step 3: Window Assembly
// Assemble the 2-D window from the line buffers and the current pixel
reg [DATA_W-1:0] window [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
always @(posedge clk) begin
    for (i = 0; i < KERNEL_SIZE; i++) begin
        for (j = 0; j < KERNEL_SIZE; j++) begin
            if (i == 0 && j == 0) begin
                // Current pixel
                window[i][j] <= pixel_in;
            end else if (i == 0) begin
                // Pixel from previous line buffer
                window[i][j] <= line_buffers[0][j-1];
            end else if (j == 0) begin
                // Pixel from previous line buffer
                window[i][j] <= line_buffers[i-1][0];
            end else begin
                // Pixel from previous line buffer
                window[i][j] <= line_buffers[i-1][j-1];
            end
        end
    end
end

// Step 4: Padding and Edge Handling
// Handle edge cases by injecting zeros or replicated border pixels
reg [DATA_W-1:0] padded_window [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
always @(posedge clk) begin
    for (i = 0; i < KERNEL_SIZE; i++) begin
        for (j = 0; j < KERNEL_SIZE; j++) begin
            if (i < (KERNEL_SIZE-1)/2 || j < (KERNEL_SIZE-1)/2 || i >= KERNEL_SIZE - (KERNEL_SIZE-1)/2 || j >= KERNEL_SIZE - (KERNEL_SIZE-1)/2) begin
                // Edge case, inject zero or replicated border pixel
                padded_window[i][j] <= 0;
            end else begin
                // Non-edge case, use original pixel
                padded_window[i][j] <= window[i][j];
            end
        end
    end
end

// Step 5: Matrix-Vector Dot Product
// Calculate the dot product of the padded window and the kernel coefficients
reg [DATA_W+GAIN_W+3-1:0] dot_product;
reg [DATA_W-1:0] kernel_coefficients [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
always @(posedge clk) begin
    dot_product <= 0;
    for (i = 0; i < KERNEL_SIZE; i++) begin
        for (j = 0; j < KERNEL_SIZE; j++) begin
            // Replace with actual kernel coefficients
            kernel_coefficients[i][j] <= i + j;
            dot_product <= dot_product + padded_window[i][j] * kernel_coefficients[i][j];
        end
    end
end

// Step 6: Convolution Core
// Output the convolved pixel
reg [DATA_W+GAIN_W-1:0] convolved_pixel;
always @(posedge clk) begin
    convolved_pixel <= dot_product[DATA_W+GAIN_W-1:0];
end

// Step 7: Output Handling
// Handle the valid output signal and the convolved pixel output
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 0;
    end else if (valid_in) begin
        valid_out_reg <= 1;
    end else begin
        valid_out_reg <= 0;
    end
end
assign valid_out = valid_out_reg;
assign pixel_out = convolved_pixel;

// Step 8: Parameterization and Instantiation
// Parameterize the design to support different kernel sizes and image widths
// No additional code needed, already parameterized

endmodule