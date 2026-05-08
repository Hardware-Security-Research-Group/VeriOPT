// Define the fp_highpass_fir module
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input   [31:0]          coeff_in,        // coefficient input
    input                   coeff_valid,     // coefficient valid signal
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 1: Define the parameters and ports
// (already defined in the module declaration)

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [0:TAP_CNT-1]; // tapped delay line
reg [31:0] data_out_reg; // output register
integer i;

// Step 3: Implement the coefficient memory
reg [31:0] coeffs [0:TAP_CNT-1]; // coefficient memory
reg [5:0] coeff_index; // coefficient index

// Step 4: Implement the multiplication and accumulation
reg [31:0] products [0:TAP_CNT-1]; // products of samples and coefficients
reg [31:0] sum; // sum of products

// Step 5: Implement the zero-extension and valid signal generation
reg [31:0] zero_extended_data; // zero-extended data
reg valid_out_reg; // valid output register

// Step 6: Implement the coefficient symmetry optimization
// (not implemented in this version)

// Step 7: Implement the runtime coefficient update (optional)
// (not implemented in this version)

// Step 8: Implement the parameterizable internal pipeline stages (optional)
// (not implemented in this version)

// Step 9: Implement the floating-point rounding mode selection (optional)
// (not implemented in this version)

// Step 10: Test and verify the module
// (testbench not included in this code)

// Implement the tapped delay line logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 2: Reset the tapped delay line
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Step 2: Shift the tapped delay line
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in;
    end
end

// Implement the coefficient memory logic
always @(posedge clk) begin
    if (coeff_valid) begin
        // Fix: Load coefficients into the coefficient memory
        coeffs[coeff_index] <= coeff_in;
        if (coeff_index < TAP_CNT-1) begin
            coeff_index <= coeff_index + 1;
        end
    end
end

// Implement the multiplication and accumulation logic
always @(posedge clk) begin
    // Step 4: Multiply each sample by its corresponding coefficient
    for (i = 0; i < TAP_CNT; i++) begin
        products[i] <= delay_line[i] * coeffs[i];
    end
    
    // Step 4: Sum the products
    sum <= products[0];
    for (i = 1; i < TAP_CNT; i++) begin
        sum <= sum + products[i];
    end
end

// Implement the zero-extension and valid signal generation logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 5: Reset the zero-extended data and valid output
        zero_extended_data <= 32'd0;
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        // Step 5: Zero-extend the data for the initial TAP_CNT-1 cycles
        if (delay_line[TAP_CNT-1] == 32'd0) begin
            zero_extended_data <= 32'd0;
        end else begin
            zero_extended_data <= delay_line[TAP_CNT-1];
        end
        
        // Step 5: Generate the valid output signal
        valid_out_reg <= (delay_line[TAP_CNT-1] != 32'd0);
    end
end

// Assign the output signals
assign data_out = sum;
assign valid_out = valid_out_reg;

// Define a helper module for the floating-point multiplier
module fp_multiplier #(
    parameter WIDTH = 32
) (
    input   [WIDTH-1:0]  a,
    input   [WIDTH-1:0]  b,
    output  [WIDTH-1:0]  product
);

// Implement the floating-point multiplier logic
// (not implemented in this version)

endmodule

// Define a helper module for the floating-point adder
module fp_adder #(
    parameter WIDTH = 32
) (
    input   [WIDTH-1:0]  a,
    input   [WIDTH-1:0]  b,
    output  [WIDTH-1:0]  sum
);

// Implement the floating-point adder logic
// (not implemented in this version)

endmodule

endmodule