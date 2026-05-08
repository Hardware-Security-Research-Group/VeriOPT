// Step 1: Module Declaration
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Define parameters for magic numbers
parameter WIDTH = 8;
parameter DEPTH = 16;

// Step 2: Input Control
reg mul_en_out_reg;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset input control signals
        mul_en_out_reg <= 1'b0;
    end else begin
        // Step 2: Input control logic
        // Sample the input enable signal and store it in a register
        if (mul_en_in) begin
            mul_en_out_reg <= 1'b1;
        end else begin
            mul_en_out_reg <= 1'b0;
        end
    end
end

// Step 3: Input Registers
reg [WIDTH-1:0] mul_a_reg;
reg [WIDTH-1:0] mul_b_reg;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset input registers
        mul_a_reg <= {WIDTH{1'b0}};
        mul_b_reg <= {WIDTH{1'b0}};
    end else begin
        // Step 3: Input registers
        // Sample the input values and store them in registers
        if (mul_en_in) begin
            // Fix: Check for valid input values using $isunknown and $bits
            if ($isunknown(mul_a) || $isunknown(mul_b)) begin
                // Handle unknown values
                $display("Warning: Unknown input value detected.");
            end else if (mul_a >= 0 && mul_a < (1 << $bits(mul_a)) && mul_b >= 0 && mul_b < (1 << $bits(mul_b))) begin
                // Fix: Use $bits to get the number of bits in mul_a and mul_b
                mul_a_reg <= mul_a;
                mul_b_reg <= mul_b;
            end else begin
                // Fix: Handle invalid input values
                $display("Warning: Invalid input value detected.");
            end
        end
    end
end

// Step 4: Partial Product Generation
reg [DEPTH-1:0] partial_product;
always @(*) begin
    // Step 4: Partial product generation
    // Generate partial products by performing bitwise operations between the multiplicand and the individual bits of the multiplier
    partial_product = {DEPTH{1'b0}};
    for (int i = 0; i < WIDTH; i++) begin
        if (mul_b_reg[i]) begin
            partial_product += {WIDTH{1'b0}, mul_a_reg} << i;
        end
    end
end

// Step 5: Partial Sum Calculation
reg [DEPTH-1:0] sum;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset partial sum
        sum <= {DEPTH{1'b0}};
    end else begin
        // Step 5: Partial sum calculation
        // Perform addition operations on the partial products
        sum <= partial_product;
    end
end

// Step 6: Final Product Calculation
reg [DEPTH-1:0] mul_out_reg;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset final product
        mul_out_reg <= {DEPTH{1'b0}};
    end else begin
        // Step 6: Final product calculation
        // Sum up all the partial sums
        mul_out_reg <= sum;
    end
end

// Step 7: Output Assignment
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset output
        mul_out <= {DEPTH{1'b0}};
    end else begin
        // Step 7: Output assignment
        // Assign the output product value based on the output enable signal
        if (mul_en_out_reg) begin
            mul_out <= mul_out_reg;
        end else begin
            mul_out <= {DEPTH{1'b0}};
        end
    end
end

// Assign output enable signal
assign mul_en_out = mul_en_out_reg;

// Fix: Add comments and documentation
// This module implements an unsigned 8-bit multiplier based on pipelining processing.
// It takes in two input signals, mul_a and mul_b, and produces an output signal, mul_out.
// The module also includes an input enable signal, mul_en_in, and an output enable signal, mul_en_out.

endmodule