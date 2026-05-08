// Step 1: Module Declaration and Parameterization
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
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1][IMG_WIDTH-1];
integer i, j;
always @(posedge clk) begin
    if (rst) begin
        // Initialize line buffers
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Shift line buffers
        for (i = KERNEL_SIZE-2; i >= 0; i--) begin
            for (j = IMG_WIDTH-2; j >= 0; j--) begin
                line_buffers[i][j+1] <= line_buffers[i][j];
            end
        end
        // Load new pixel into line buffers
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            line_buffers[i][0] <= (i == 0) ? pixel_in : line_buffers[i-1][0];
        end
    end
end

// Step 3: Pixel Shift Register
reg [DATA_W-1:0] pixel_shift_register [KERNEL_SIZE-1];
always @(posedge clk) begin
    if (rst) begin
        // Initialize pixel shift register
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            pixel_shift_register[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift pixel shift register
        for (i = KERNEL_SIZE-2; i >= 0; i--) begin
            pixel_shift_register[i] <= pixel_shift_register[i-1];
        end
        // Load new pixel into pixel shift register
        pixel_shift_register[0] <= pixel_in;
    end
end

// Step 4: Convolution as Matrix-Vector Dot Product
reg [DATA_W+GAIN_W+($clog2(KERNEL_SIZE*KERNEL_SIZE))-1:0] dot_product;
reg [DATA_W+GAIN_W-1:0] COEFFS [KERNEL_SIZE][KERNEL_SIZE];
integer k, l;
always @(posedge clk) begin
    if (rst) begin
        // Initialize dot product
        dot_product <= 0;
    end else if (valid_in) begin
        // Compute dot product
        dot_product <= 0;
        for (k = 0; k < KERNEL_SIZE; k++) begin
            for (l = 0; l < KERNEL_SIZE; l++) begin
                dot_product <= dot_product + (line_buffers[k][l] * COEFFS[k][l]);
            end
        end
    end
end

// Step 5: Image-Width Parameterization
// No additional code needed for image-width parameterization

// Step 6: Padding Handling
// No additional code needed for padding handling

// Step 7: Output Generation
assign pixel_out = dot_product[DATA_W+GAIN_W-1:0];

// Step 8: Valid Signal Generation
reg valid_out_reg;
always @(posedge clk) begin
    if (rst) begin
        // Initialize valid_out signal
        valid_out_reg <= 0;
    end else if (valid_in) begin
        // Set valid_out signal
        valid_out_reg <= (dot_product != 0);
    end
end
assign valid_out = valid_out_reg;

// Step 9: Reset and Initialization
// No additional code needed for reset and initialization

// Step 10: Testing and Verification
// No additional code needed for testing and verification

endmodule

// Helper module for COEFFS
module coeffs #(
    parameter KERNEL_SIZE = 3
) (
    output reg [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0] COEFFS
);
integer i, j;
always @(posedge clk) begin
    // Initialize COEFFS
    for (i = 0; i < KERNEL_SIZE; i++) begin
        for (j = 0; j < KERNEL_SIZE; j++) begin
            COEFFS[i][j] <= (i == j) ? 1 : 0;
        end
    end
end
endmodule