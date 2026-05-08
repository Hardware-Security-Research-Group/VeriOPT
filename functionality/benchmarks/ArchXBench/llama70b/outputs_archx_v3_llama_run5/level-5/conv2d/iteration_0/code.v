// Step 1: Define the Module and Parameters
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

// Step 2: Design the Line Buffer Generator
reg [DATA_W-1:0] line_buffer [KERNEL_SIZE-1:0][IMG_WIDTH-1:0];
integer i, j;

// Step 3: Implement the Convolution as a Matrix-Vector Dot Product
reg [DATA_W+GAIN_W+ $clog2(KERNEL_SIZE*KERNEL_SIZE)-1:0] dot_product;
reg [DATA_W-1:0] kernel_coefficients [KERNEL_SIZE*KERNEL_SIZE-1:0];
reg [DATA_W+GAIN_W-1:0] pixel_out_reg;

// Step 4: Handle Edge Cases and Padding
reg [DATA_W-1:0] padded_pixel;
reg [KERNEL_SIZE-1:0] edge_case;

// Step 5: Implement the Output Logic
assign valid_out = (line_buffer[0][0] != 0) && (line_buffer[KERNEL_SIZE-2][0] != 0);

// Step 6: Implement the Control Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize line buffers
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffer[i][j] <= 0;
            end
        end
        dot_product <= 0;
        pixel_out_reg <= 0;
    end else if (valid_in) begin
        // Shift line buffers
        for (i = KERNEL_SIZE-2; i > 0; i--) begin
            line_buffer[i] <= line_buffer[i-1];
        end
        line_buffer[0] <= {pixel_in, line_buffer[0][DATA_W-1:0]};
        
        // Calculate dot product
        dot_product <= 0;
        for (i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
            dot_product <= dot_product + (line_buffer[i/KERNEL_SIZE][i%KERNEL_SIZE] * kernel_coefficients[i]);
        end
        
        // Handle edge cases and padding
        if (edge_case == 0) begin
            padded_pixel <= 0;
        end else if (edge_case == 1) begin
            padded_pixel <= line_buffer[0][0];
        end else if (edge_case == 2) begin
            padded_pixel <= line_buffer[KERNEL_SIZE-2][0];
        end
        
        // Update output
        pixel_out_reg <= dot_product[DATA_W+GAIN_W-1:0];
    end
end

// Step 7: Parameterize the Image Width
always @(posedge clk) begin
    if (line_buffer[KERNEL_SIZE-2][IMG_WIDTH-1] != 0) begin
        // Wrap line buffer
        line_buffer[KERNEL_SIZE-2][0] <= line_buffer[KERNEL_SIZE-2][IMG_WIDTH-1];
    end
end

assign pixel_out = pixel_out_reg;

endmodule

// Helper module for kernel coefficients
module kernel_coefficients_module #(
    parameter KERNEL_SIZE = 3
) (
    output reg [7:0] kernel_coefficients [KERNEL_SIZE*KERNEL_SIZE-1:0]
);
    always @(posedge KERNEL_SIZE) begin
        // Initialize kernel coefficients
        for (integer i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i++) begin
            kernel_coefficients[i] <= i;
        end
    end
endmodule

// Instantiate kernel coefficients module
kernel_coefficients_module #(.KERNEL_SIZE(3)) kernel_coefficients_module_inst (
    .kernel_coefficients(kernel_coefficients)
);