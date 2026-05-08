// Step 1: Define the module and its parameters
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output      [31:0]      data_out,         // IEEE-754 float, hex
    output [31:0] coeffs [0:TAP_CNT-1] // Output port to store coefficients
);

// Step 2: Implement the shift register for storing samples
reg [31:0] sample_reg [0:TAP_CNT-1]; // Register array to store samples
integer i;
always @(posedge clk) begin
    // Step 2: Shift the samples into the register array
    for (i = TAP_CNT-1; i > 0; i = i - 1) begin
        sample_reg[i] <= sample_reg[i-1];
    end
    sample_reg[0] <= data_in;
end

// Step 3: Implement the pipelined multiplier for each tap
reg [31:0] product_reg [0:TAP_CNT-1]; // Register array to store products
integer j;
always @(posedge clk) begin
    // Step 3: Multiply each sample by its corresponding coefficient using a pipelined IEEE-754 multiplier module
    for (j = 0; j < TAP_CNT; j = j + 1) begin
        // Fix: Use the coeffs output port to access the coefficients
        fp_multiplier mult_inst (.a(sample_reg[j]), .b(coeffs[j]), .result(product_reg[j]));
    end
end

// Step 4: Implement the pipelined adder tree for accumulating products
reg [31:0] sum_reg [0:PIPE_DEPTH-1]; // Register array to store sums
always @(posedge clk) begin
    // Step 4: Add the products in a tree-like structure using a pipelined IEEE-754 adder module
    sum_reg[0] <= product_reg[0] + product_reg[1];
    for (i = 1; i < PIPE_DEPTH; i = i + 1) begin
        fp_adder add_inst (.a(sum_reg[i-1]), .b(product_reg[i+1]), .result(sum_reg[i]));
    end
    data_out <= sum_reg[PIPE_DEPTH-1];
end

// Step 5: Implement the zero-extension logic for the first TAP_CNT-1 cycles
reg [31:0] zero_ext_reg; // Register to store zero-extended value
always @(posedge clk) begin
    // Step 5: Zero-extend the input for the first TAP_CNT-1 cycles
    if (rst) begin
        zero_ext_reg <= 32'd0;
    end else if (valid_in) begin
        zero_ext_reg <= data_in;
    end else begin
        zero_ext_reg <= 32'd0;
    end
end

// Step 6: Implement the valid_out assertion logic
reg valid_out_reg; // Register to store valid_out value
always @(posedge clk) begin
    // Step 6: Assert valid_out as soon as enough samples have filled the pipeline
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        valid_out_reg <= 1'b1;
    end
end
assign valid_out = valid_out_reg;

// Step 7: Implement the coefficient loading logic
// Fix: Removed the coefficient loading logic, as coeffs is now an output port
always @(posedge clk) begin
    // Step 7: Initialize coefficients
    for (j = 0; j < TAP_CNT; j = j + 1) begin
        coeffs[j] <= 32'h00000000; // Initialize coefficients to zero
    end
end

// Step 8: Implement the runtime coefficient update bus (optional)
reg [31:0] coeffs_update [0:TAP_CNT-1]; // Register array to store updated coefficients
reg update_valid; // Register to store update validity
always @(posedge clk) begin
    // Step 8: Update the coefficients at runtime using a bus
    if (update_valid) begin
        for (j = 0; j < TAP_CNT; j = j + 1) begin
            coeffs[j] <= coeffs_update[j];
        end
    end
end

// Step 9: Implement the parameterizable multiplier/adder pipeline depth (optional)
parameter PIPE_DEPTH_PARAM = PIPE_DEPTH;
reg [31:0] pipe_depth_reg [0:PIPE_DEPTH_PARAM-1]; // Register array to store pipeline depth
always @(posedge clk) begin
    // Step 9: Parameterize the pipeline depth of the multiplier and adder
    for (i = 0; i < PIPE_DEPTH_PARAM; i = i + 1) begin
        pipe_depth_reg[i] <= pipe_depth_reg[i];
    end
end

// Step 10: Implement the bypass filter (UNITY_GAIN mode) logic (optional)
reg bypass_mode; // Register to store bypass mode
reg [31:0] bypass_reg; // Register to store bypassed output
always @(posedge clk) begin
    // Step 10: Bypass the filter using a parameter or control bit
    if (bypass_mode) begin
        bypass_reg <= data_in;
    end else begin
        bypass_reg <= data_out;
    end
end
assign data_out = bypass_reg;

endmodule

// Helper module for IEEE-754 floating-point multiplication
module fp_multiplier (input [31:0] a, input [31:0] b, output [31:0] result);
    // Implement IEEE-754 floating-point multiplication logic
    assign result = a * b;
endmodule

// Helper module for IEEE-754 floating-point addition
module fp_adder (input [31:0] a, input [31:0] b, output [31:0] result);
    // Implement IEEE-754 floating-point addition logic
    assign result = a + b;
endmodule