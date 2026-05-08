// Step 1: Define the module and its parameters
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input   [31:0]          coeffs_mem_in [0:TAP_CNT-1], // coefficient memory input
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [0:TAP_CNT-1]; // tapped delay line
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize delay line to zero
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift delay line to the right and add new sample at the leftmost tap
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in;
    end
end

// Step 3: Implement the coefficient memory
reg [31:0] coeffs_mem [0:TAP_CNT-1]; // coefficient memory
always @(posedge clk) begin
    // Initialize coefficients using coeffs_mem_in input
    for (i = 0; i < TAP_CNT; i++) begin
        coeffs_mem[i] <= coeffs_mem_in[i];
    end
end

// Step 4: Implement the multiplication and addition pipeline
wire [31:0] products [0:TAP_CNT-1]; // products of samples and coefficients
wire [31:0] sum; // sum of products
// Multiply each sample with its corresponding coefficient
genvar j;
generate
    for (j = 0; j < TAP_CNT; j++) begin
        // IEEE-754 floating-point multiplier
        fp_multiplier #(.WIDTH(32)) mult(
            .a(delay_line[j]),
            .b(coeffs_mem[j]),
            .y(products[j])
        );
    end
endgenerate
// Sum the products in a pipelined fashion
fp_adder_tree #(.WIDTH(32), .DEPTH(PIPE_DEPTH)) add_tree(
    .inputs(products),
    .output(sum)
);

// Step 5: Implement the zero-extension and output handling
reg valid_out_reg;
reg [31:0] data_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
        data_out_reg <= 32'd0;
    end else begin
        // Zero-extend the input for the initial TAP_CNT-1 cycles after reset
        if (delay_line[TAP_CNT-1] == 32'd0) begin
            valid_out_reg <= 1'b0;
            data_out_reg <= 32'd0;
        end else begin
            valid_out_reg <= 1'b1;
            data_out_reg <= sum;
        end
    end
end
assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

// Step 6: Implement coefficient symmetry optimization
// Since the coefficients are symmetric, we can sum sample pairs before multiplication
// to reduce hardware
reg [31:0] sample_pairs [0:(TAP_CNT/2)-1]; // sample pairs
always @(posedge clk) begin
    for (i = 0; i < (TAP_CNT/2); i++) begin
        sample_pairs[i] <= delay_line[i] + delay_line[TAP_CNT-1-i];
    end
end
// Update the multiplication and addition pipeline to use sample pairs
wire [31:0] products_sym [0:(TAP_CNT/2)-1]; // products of sample pairs and coefficients
genvar k;
generate
    for (k = 0; k < (TAP_CNT/2); k++) begin
        // IEEE-754 floating-point multiplier
        fp_multiplier #(.WIDTH(32)) mult_sym(
            .a(sample_pairs[k]),
            .b(coeffs_mem[k]),
            .y(products_sym[k])
        );
    end
endgenerate
// Sum the products in a pipelined fashion
fp_adder_tree #(.WIDTH(32), .DEPTH(PIPE_DEPTH)) add_tree_sym(
    .inputs(products_sym),
    .output(sum)
);

// Step 7: Implement runtime coefficient update
// Add a load interface to update the coefficients at runtime
reg [31:0] coeffs_mem_load [0:TAP_CNT-1]; // coefficient memory load
always @(posedge clk) begin
    // Update coefficients using coeffs_mem_load input
    for (i = 0; i < TAP_CNT; i++) begin
        coeffs_mem[i] <= coeffs_mem_load[i];
    end
end

// Step 8: Implement floating-point rounding mode selection
// Add a parameter to select the rounding mode
parameter ROUNDING_MODE = 0; // 0: round-to-nearest, 1: round-to-zero, 2: round-to-infinity
// Update the multiplication and addition pipeline to use the selected rounding mode
fp_multiplier #(.WIDTH(32), .ROUNDING_MODE(ROUNDING_MODE)) mult_round(
    .a(delay_line[0]),
    .b(coeffs_mem[0]),
    .y(products[0])
);

// Helper modules
module fp_multiplier #(
    parameter WIDTH = 32,
    parameter ROUNDING_MODE = 0
) (
    input   [WIDTH-1:0] a,
    input   [WIDTH-1:0] b,
    output  [WIDTH-1:0] y
);
    // IEEE-754 floating-point multiplier implementation
    // ...
endmodule

module fp_adder_tree #(
    parameter WIDTH = 32,
    parameter DEPTH = 2
) (
    input   [WIDTH-1:0] inputs [0:DEPTH-1],
    output  [WIDTH-1:0] output
);
    // IEEE-754 floating-point adder tree implementation
    // ...
endmodule