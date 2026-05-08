// Top-level module for 2D Convolution Streaming Stencil Pipeline
module conv2d #(
    parameter DATA_W      = 8,   // Bit width of input pixel
    parameter IMG_WIDTH   = 64,  // Image line length (pixels)
    parameter KERNEL_SIZE = 3,   // Odd kernel dimension (3–7)
    parameter GAIN_W      = 4    // Bit growth to avoid overflow
) (
    input                        clk,        // Clock signal
    input                        rst,        // Synchronous reset (active-high)
    input                        valid_in,   // Input-pixel valid
    input      [DATA_W-1:0]      pixel_in,   // Serial image pixel stream (raster order)
    output reg                   valid_out,  // Output-pixel valid
    output reg [DATA_W+GAIN_W-1:0] pixel_out // Convolved pixel (extended width)
);

    // **Step 2: Line Buffer Initialization**
    // Instantiate line buffers to hold image rows.
    reg [DATA_W-1:0] line_buffers[KERNEL_SIZE-1:0][IMG_WIDTH-1:0];

    // **Step 3: Pixel Shift Register**
    // Implement pixel shift register to assemble the 2D stencil window.
    reg [DATA_W-1:0] pixel_shift_reg[KERNEL_SIZE-1:0];

    // **Step 4: Window Validity Check**
    // Logic to determine when stencil window is valid.
    reg valid_window;
    integer i, j;

    // **Step 5: Convolution Calculation**
    // Accumulate the convolution results.
    reg [DATA_W+GAIN_W+$clog2(KERNEL_SIZE*KERNEL_SIZE)-1:0] convolution_result;
    reg [DATA_W-1:0] kernel_coeffs[KERNEL_SIZE*KERNEL_SIZE-1:0];

    // **Step 8: Padding and Edge Handling**
    // Logic for edge handling with zero-padding.
    wire [DATA_W-1:0] padded_pixel_in;
    // Fix: Implementing padding condition to zero-pad at edges
    // Assuming a simple padding condition for illustration
    reg [$clog2(IMG_WIDTH)-1:0] pixel_position; // Track pixel position
    assign padded_pixel_in = (pixel_position < (KERNEL_SIZE/2) || pixel_position >= (IMG_WIDTH - KERNEL_SIZE/2)) ? 0 : pixel_in;

    // Kernel coefficients loading
    initial begin
        // Load default coefficients; can be updated at runtime
        kernel_coeffs[0] = 1;
        kernel_coeffs[1] = 1;
        kernel_coeffs[2] = 1;
        kernel_coeffs[3] = 1;
        kernel_coeffs[4] = 1;
        kernel_coeffs[5] = 1;
        kernel_coeffs[6] = 1;
        kernel_coeffs[7] = 1;
        kernel_coeffs[8] = 1;
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // **Reset Logic**
            valid_out <= 0;
            convolution_result <= 0;
            pixel_position <= 0;
        end else if (valid_in) begin
            // **Step 2 & 3: Fill Line Buffers and Pixel Shift Register**
            // Shift pixels into line buffers
            for (i = KERNEL_SIZE-1; i > 0; i = i - 1) begin
                for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                    line_buffers[i][j] <= line_buffers[i-1][j];
                end
            end
            line_buffers[0][0] <= padded_pixel_in;
            for (j = 1; j < IMG_WIDTH; j = j + 1) begin
                line_buffers[0][j] <= line_buffers[0][j-1];
            end

            // Shift pixels into pixel shift register
            for (i = KERNEL_SIZE-1; i > 0; i = i - 1) begin
                pixel_shift_reg[i] <= pixel_shift_reg[i-1];
            end
            pixel_shift_reg[0] <= padded_pixel_in;

            // **Step 4: Validate Window**
            // Fix: Implementing the condition for valid window
            valid_window <= (pixel_position >= (KERNEL_SIZE/2) && pixel_position < (IMG_WIDTH - KERNEL_SIZE/2));
            
            if (valid_window) begin
                // **Step 5: Perform Convolution**
                convolution_result <= 0;
                for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                    for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                        convolution_result <= convolution_result + pixel_shift_reg[i] * kernel_coeffs[i * KERNEL_SIZE + j];
                    end
                end

                // **Step 6: Accumulation and Rounding**
                // Fix: Implement optional rounding logic if required
                pixel_out <= convolution_result[DATA_W+GAIN_W-1:0];
                valid_out <= 1;
            end else begin
                valid_out <= 0;
            end

            // Update pixel position
            pixel_position <= pixel_position + 1;
            if (pixel_position == IMG_WIDTH - 1) begin
                pixel_position <= 0; // Reset position for new row
            end
        end
    end

    // **Step 9: Runtime Kernel Coefficient Loading**
    // Fix: Implement logic for runtime updating of kernel coefficients if necessary

    // **Step 10: Image Width Parameterization**
    // Fix: Implement logic to handle varying image widths and line buffer addressing

endmodule