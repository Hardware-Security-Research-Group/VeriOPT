module TopModule(
    input [99:0] a,  // 100-bit input a
    input [99:0] b,  // 100-bit input b
    input sel,        // 1-bit select signal
    output [99:0] out // 100-bit output
);

// Step 1: Module Declaration
// The module TopModule is declared with the specified input and output ports.

// Step 2: Conditional Statement
// Use a conditional statement to check the value of the sel input.
// If sel is 0, assign the value of a to out.
// If sel is 1, assign the value of b to out.
always @(*) begin
    // Step 3: Assign Output
    // Use a continuous assignment statement to assign the selected value to the out output port.
    if (sel == 1'b0) begin
        // If sel is 0, assign the value of a to out.
        out = a;
    end else begin
        // If sel is 1, assign the value of b to out.
        out = b;
    end
end

endmodule