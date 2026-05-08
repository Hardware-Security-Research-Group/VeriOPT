// Step 1: Define the module and its parameters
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

// Step 2: Implement the line buffer generator
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1:0][IMG_WIDTH-1:0]; // (KERNEL_SIZE-1) line buffers
reg [KERNEL_SIZE-1:0] line_buffer_index; // counter to keep track of the current line buffer index

// Step 3: Implement the pixel shift register
reg [DATA_W-1:0] pixel_shift_register [KERNEL_SIZE-1:0]; // pixel shift register

// Step 4: Assemble the 2D window
reg [DATA_W-1:0] window [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0]; // 2D window

// Step 5: Implement the convolution as a matrix-vector dot product
reg [DATA_W+GAIN_W+($clog2(KERNEL_SIZE*KERNEL_SIZE))-1:0] convolution_result; // register to accumulate the convolution result
reg [DATA_W-1:0] kernel_coefficients [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0]; // kernel coefficients

// Step 6: Handle padding
reg [DATA_W-1:0] padded_pixel; // padded pixel value

// Step 7: Implement the output logic
reg valid_out_reg; // register to store the valid_out signal
reg [DATA_W+GAIN_W-1:0] pixel_out_reg; // register to store the pixel_out value

// Step 8: Implement the reset logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the line buffers // Fix: Initialize line buffers to zero
        for (int i = 0; i < KERNEL_SIZE-1; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 0;
            end
        end
        // Reset the pixel shift register // Fix: Initialize pixel shift register to zero
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            pixel_shift_register[i] <= 0;
        end
        // Reset the convolution logic // Fix: Initialize convolution result to zero
        convolution_result <= 0;
        // Reset the output logic // Fix: Initialize valid_out and pixel_out to zero
        valid_out_reg <= 0;
        pixel_out_reg <= 0;
    end else begin
        // Implement the line buffer generator
        if (valid_in) begin
            // Shift the line buffers // Fix: Shift line buffers correctly
            for (int i = KERNEL_SIZE-2; i >= 0; i--) begin
                for (int j = 0; j < IMG_WIDTH; j++) begin
                    line_buffers[i+1][j] <= line_buffers[i][j];
                end
            end
            // Update the first line buffer // Fix: Update first line buffer correctly
            for (int j = 0; j < IMG_WIDTH; j++) begin
                if (j == 0) begin
                    line_buffers[0][j] <= pixel_in;
                end else begin
                    line_buffers[0][j] <= line_buffers[0][j-1];
                end
            end
        end
        // Implement the pixel shift register
        if (valid_in) begin
            // Shift the pixel shift register // Fix: Shift pixel shift register correctly
            for (int i = KERNEL_SIZE-2; i >= 0; i--) begin
                pixel_shift_register[i+1] <= pixel_shift_register[i];
            end
            // Update the first pixel in the shift register // Fix: Update first pixel in shift register correctly
            pixel_shift_register[0] <= pixel_in;
        end
        // Assemble the 2D window
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                if (i == 0) begin
                    window[i][j] <= pixel_shift_register[j];
                end else begin
                    window[i][j] <= line_buffers[i-1][j];
                end
            end
        end
        // Implement the convolution as a matrix-vector dot product
        convolution_result <= 0;
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                convolution_result <= convolution_result + (window[i][j] * kernel_coefficients[i][j]);
            end
        end
        // Handle padding
        if (line_buffer_index < (KERNEL_SIZE-1)/2) begin
            padded_pixel <= 0; // zero-padding
        end else if (line_buffer_index >= IMG_WIDTH - (KERNEL_SIZE-1)/2) begin
            padded_pixel <= line_buffers[KERNEL_SIZE-2][IMG_WIDTH-1]; // replicate-padding
        end else begin
            padded_pixel <= line_buffers[KERNEL_SIZE-2][line_buffer_index];
        end
        // Implement the output logic
        if (convolution_result > 0) begin
            valid_out_reg <= 1;
            pixel_out_reg <= convolution_result;
        end else begin
            valid_out_reg <= 0;
            pixel_out_reg <= 0;
        end
    end
end

// Step 9: Parameterize the design
always @(posedge clk) begin
    if (valid_in) begin
        // Update the line buffer index // Fix: Update line buffer index correctly
        line_buffer_index <= line_buffer_index + 1;
        if (line_buffer_index >= IMG_WIDTH) begin
            line_buffer_index <= 0;
        end
    end
end

assign valid_out = valid_out_reg;
assign pixel_out = pixel_out_reg;

endmodule

// Define a helper module for the kernel coefficients
module kernel_coefficients #(
    parameter KERNEL_SIZE = 3
) (
    input clk,
    output reg [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0] coefficients
);
    always @(posedge clk) begin
        // Initialize the kernel coefficients // Fix: Initialize kernel coefficients correctly
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                if (i == j) begin
                    coefficients[i][j] <= 1;
                end else begin
                    coefficients[i][j] <= 0;
                end
            end
        end
    end
endmodule