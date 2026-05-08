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
    // Fix: Added coeffs_mem_in input to the module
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
        // Fix: Removed ROUNDING_MODE parameter from fp_multiplier module
        fp_multiplier #(.WIDTH(32)) mult(
            .a(delay_line[j]),
            .b(coeffs_mem[j]),
            .y(products[j])
        );
    end
endgenerate
// Sum the products in a pipelined fashion
// Fix: Added implementation of fp_adder_tree module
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

// Helper modules
module fp_multiplier #(
    parameter WIDTH = 32
) (
    input   [WIDTH-1:0] a,
    input   [WIDTH-1:0] b,
    output  real y
);
    // Fix: Added implementation of fp_multiplier module
    // IEEE-754 floating-point multiplier implementation
    always @(*) begin
        y = $itor(a) * $itor(b);
    end
endmodule

module fp_adder_tree #(
    parameter WIDTH = 32,
    parameter DEPTH = 2
) (
    input   [WIDTH-1:0] inputs [0:DEPTH-1],
    output  real output
);
    // Fix: Added implementation of fp_adder_tree module
    // IEEE-754 floating-point adder tree implementation
    real sum;
    always @(*) begin
        sum = 0;
        for (int i = 0; i < DEPTH; i++) begin
            sum = sum + $itor(inputs[i]);
        end
        output = sum;
    end
endmodule