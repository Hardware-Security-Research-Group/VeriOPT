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

// Step 2: Design the line buffer generator
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1][IMG_WIDTH-1:0];
reg [DATA_W-1:0] pixel_shift_register [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];

// Step 3: Implement the convolution as a matrix-vector dot product
reg [DATA_W+GAIN_W+2-1:0] accumulator;
reg [DATA_W+GAIN_W-1:0] kernel_coefficients [KERNEL_SIZE*KERNEL_SIZE-1:0];

// Step 4: Handle edge cases and padding
reg [DATA_W-1:0] padded_pixel;
reg [DATA_W-1:0] replicated_border_pixel;

// Step 5: Implement the image-width parameterization
reg [DATA_W-1:0] line_buffer_data [IMG_WIDTH-1:0];

// Step 6: Design the output logic
reg valid_out_reg;
reg [DATA_W+GAIN_W-1:0] pixel_out_reg;

// Step 7: Implement the reset and clocking logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all registers
        valid_out_reg <= 1'b0;
        pixel_out_reg <= {DATA_W+GAIN_W{1'b0}};
        for (int i = 0; i < KERNEL_SIZE-1; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= {DATA_W{1'b0}};
            end
        end
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                pixel_shift_register[i][j] <= {DATA_W{1'b0}};
            end
        end
    end else begin
        // Update line buffers and pixel shift register
        for (int i = 0; i < KERNEL_SIZE-1; i++) begin
            for (int j = 0; j < IMG_WIDTH-1; j++) begin
                line_buffers[i][j] <= line_buffers[i][j+1];
            end
            line_buffers[i][IMG_WIDTH-1] <= pixel_in;
        end
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE-1; j++) begin
                pixel_shift_register[i][j] <= pixel_shift_register[i][j+1];
            end
            pixel_shift_register[i][KERNEL_SIZE-1] <= line_buffers[i][IMG_WIDTH-1];
        end

        // Perform convolution
        accumulator <= {DATA_W+GAIN_W+2{1'b0}};
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                accumulator <= accumulator + (pixel_shift_register[i][j] * kernel_coefficients[i*KERNEL_SIZE+j]);
            end
        end

        // Handle edge cases and padding
        if (pixel_in == {DATA_W{1'b0}}) begin
            padded_pixel <= {DATA_W{1'b0}};
        end else begin
            padded_pixel <= pixel_in;
        end

        // Update output
        valid_out_reg <= valid_in;
        pixel_out_reg <= accumulator[DATA_W+GAIN_W-1:0];
    end
end

// Step 8: Parameterize the kernel coefficients
always @(posedge clk) begin
    // Load kernel coefficients
    for (int i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
        kernel_coefficients[i] <= i; // Replace with actual kernel coefficients
    end
end

assign valid_out = valid_out_reg;
assign pixel_out = pixel_out_reg;

endmodule