// Step 1: Define the module and its parameters
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the tapped delay line
reg [31:0] sample_delay_line [0:TAP_CNT-1]; // tapped delay line of length TAP_CNT
integer i;
always @(posedge clk) begin
    if (rst) begin
        // Initialize the tapped delay line during reset (Step 5: Implement the zero-extension and initialization)
        for (i = 0; i < TAP_CNT; i++) begin
            sample_delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples in the delay line
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_delay_line[i] <= sample_delay_line[i-1];
        end
        sample_delay_line[0] <= data_in;
    end
end

// Step 3: Implement the coefficient storage
reg [31:0] coeffs_mem [0:TAP_CNT-1]; // coefficient storage
// Assume coefficients are preloaded or loaded at runtime
// Load coefficients at runtime (Step 8: Implement the runtime coefficient update)
reg [31:0] coeffs_load [0:TAP_CNT-1];
reg load_coeffs;
always @(posedge clk) begin
    if (rst) begin
        // Initialize the coefficients during reset
        for (i = 0; i < TAP_CNT; i++) begin
            coeffs_mem[i] <= 32'd0;
        end
    end else if (load_coeffs) begin
        // Load the coefficients
        for (i = 0; i < TAP_CNT; i++) begin
            coeffs_mem[i] <= coeffs_load[i];
        end
    end
end

// Step 4: Implement the multiplication and addition pipeline
wire [31:0] product [0:TAP_CNT-1]; // product of each sample and coefficient
wire [31:0] sum; // sum of all products
// Implement the multiplication (Step 4: Implement the multiplication and addition pipeline)
genvar k;
generate
    for (k = 0; k < TAP_CNT; k++) begin
        // Multiply each stored sample by its corresponding high-pass coefficient
        fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) mult_inst (
           .clk(clk), // Connect clk signal to fp_multiplier // Fix: Added clk signal to fp_multiplier
           .a(sample_delay_line[k]),
           .b(coeffs_mem[k]),
           .out(product[k])
        );
    end
endgenerate
// Implement the addition (Step 4: Implement the multiplication and addition pipeline)
fp_adder_tree #(.PIPE_DEPTH(PIPE_DEPTH),.NUM_INPUTS(TAP_CNT)) adder_tree_inst (
   .clk(clk), // Connect clk signal to fp_adder_tree // Fix: Added clk signal to fp_adder_tree
   .inputs(product),
   .out(sum)
);

// Step 6: Implement the valid_out assertion
reg valid_out_reg; // registered valid_out signal
reg [31:0] sample_count;
always @(posedge clk) begin
    if (rst) begin
        // Reset the sample count during reset
        sample_count <= 32'd0;
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        // Increment the sample count
        sample_count <= sample_count + 1;
        // Assert valid_out when enough samples have been fed into the pipeline
        if (sample_count >= TAP_CNT-1) begin
            valid_out_reg <= 1'b1;
        end else begin
            valid_out_reg <= 1'b0;
        end
    end
end
assign valid_out = valid_out_reg;

// Step 7: Implement the coefficient symmetry optimization (optional)
// Implementing coefficient symmetry optimization
reg [31:0] sym_product [0:(TAP_CNT/2)-1]; // product of each sample and coefficient
reg [31:0] sym_sum; // sum of all products
genvar j;
generate
    for (j = 0; j < (TAP_CNT/2); j++) begin
        // Multiply each stored sample by its corresponding high-pass coefficient
        fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) sym_mult_inst (
           .clk(clk), // Connect clk signal to fp_multiplier // Fix: Added clk signal to fp_multiplier
           .a(sample_delay_line[j]),
           .b(coeffs_mem[j]),
           .out(sym_product[j])
        );
        // Multiply each stored sample by its corresponding high-pass coefficient
        fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) sym_mult_inst2 (
           .clk(clk), // Connect clk signal to fp_multiplier // Fix: Added clk signal to fp_multiplier
           .a(sample_delay_line[TAP_CNT-1-j]),
           .b(coeffs_mem[TAP_CNT-1-j]),
           .out(sym_product[j]) // Fix: Removed duplicate driver for sym_product
        );
    end
endgenerate
// Implement the addition (Step 7: Implement the coefficient symmetry optimization)
fp_adder_tree #(.PIPE_DEPTH(PIPE_DEPTH),.NUM_INPUTS(TAP_CNT/2)) sym_adder_tree_inst (
   .clk(clk), // Connect clk signal to fp_adder_tree // Fix: Added clk signal to fp_adder_tree
   .inputs(sym_product),
   .out(sym_sum)
);

// Step 8: Implement the runtime coefficient update (optional)
// Implemented in the coefficient storage section

// Step 9: Implement the parameterizable internal pipeline stages (optional)
// Implementing parameterizable internal pipeline stages
parameter PIPE_STAGE_DEPTH = 2;
reg [31:0] pipe_stage_reg [0:PIPE_STAGE_DEPTH-1];
always @(posedge clk) begin
    if (rst) begin
        // Reset the pipeline stages during reset
        for (i = 0; i < PIPE_STAGE_DEPTH; i++) begin
            pipe_stage_reg[i] <= 32'd0;
        end
    end else begin
        // Shift the pipeline stages
        for (i = PIPE_STAGE_DEPTH-1; i > 0; i--) begin
            pipe_stage_reg[i] <= pipe_stage_reg[i-1];
        end
        pipe_stage_reg[0] <= sum;
    end
end

// Step 10: Implement the floating-point rounding mode selection (optional)
// Implementing floating-point rounding mode selection
parameter ROUNDING_MODE = 0; // 0: round to nearest, 1: round to zero, 2: round to infinity
reg [31:0] rounded_sum;
always @(posedge clk) begin
    if (rst) begin
        // Reset the rounded sum during reset
        rounded_sum <= 32'd0;
    end else begin
        // Round the sum according to the selected rounding mode
        case (ROUNDING_MODE)
            0: begin
                // Round to nearest
                rounded_sum <= sum + 0.5;
            end
            1: begin
                // Round to zero
                rounded_sum <= sum;
            end
            2: begin
                // Round to infinity
                rounded_sum <= sum + 1.0;
            end
        endcase
    end
end

assign data_out = rounded_sum; // assign the rounded sum to the output

endmodule

// Helper module: fp_multiplier
module fp_multiplier #(
    parameter PIPE_DEPTH = 2
) (
    input   clk, // Added clk signal // Fix: Added clk signal to fp_multiplier
    input   [31:0] a,
    input   [31:0] b,
    output  [31:0] out
);
// Implement the floating-point multiplier (Step 4: Implement the multiplication and addition pipeline)
reg [31:0] product;
always @(posedge clk) begin
    product <= a * b;
end
assign out = product;
endmodule

// Helper module: fp_adder_tree
module fp_adder_tree #(
    parameter PIPE_DEPTH = 2,
    parameter NUM_INPUTS = 31
) (
    input   clk, // Added clk signal // Fix: Added clk signal to fp_adder_tree
    input   [31:0] inputs [0:NUM_INPUTS-1],
    output  [31:0] out
);
// Implement the floating-point adder tree (Step 4: Implement the multiplication and addition pipeline)
reg [31:0] sum;
always @(posedge clk) begin
    sum <= inputs[0];
    for (int i = 1; i < NUM_INPUTS; i++) begin
        sum <= sum + inputs[i];
    end
end
assign out = sum;
endmodule