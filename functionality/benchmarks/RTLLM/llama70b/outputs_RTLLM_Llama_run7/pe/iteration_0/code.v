module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] c
);

// Step 1: Define the Module and Parameters
// The module name is "pe" with input and output ports as specified in the problem statement.

// Step 2: Declare the Accumulator Register
reg [31:0] c_reg; // Declare a 32-bit register "c_reg" to store the accumulated result.

always @(posedge clk or posedge rst) begin
    // Step 3: Implement the Reset Condition
    // Check if the reset signal (rst) is high (1).
    if (rst) begin
        // If the reset signal (rst) is high, set the register "c_reg" to 0.
        c_reg <= 32'd0;
    end else begin
        // Step 4: Implement the Multiplication and Accumulation
        // Check if the reset signal (rst) is low (0).
        // If the reset signal (rst) is low, perform the multiplication of input operands "a" and "b" and accumulate the result into the register "c_reg".
        c_reg <= c_reg + (a * b);
    end
end

// Step 5: Assign the Output
// Assign the value of the register "c_reg" to the output port "c".
assign c = c_reg;

endmodule