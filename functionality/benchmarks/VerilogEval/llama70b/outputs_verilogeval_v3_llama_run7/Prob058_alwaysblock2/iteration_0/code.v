module TopModule (
    input clk,
    input a,
    input b,
    output out_assign,
    output out_always_comb,
    output reg out_always_ff
);

// Step 1: Declare the module
// The module TopModule is declared with input ports clk, a, and b, and output ports out_assign, out_always_comb, and out_always_ff.

// Step 2: Implement the assign statement
// Using the assign keyword to implement an XOR gate for out_assign using the inputs a and b.
assign out_assign = a ^ b; // Implementation of XOR gate using assign statement

// Step 3: Implement the combinational always block
// Using the always keyword with the @(*) sensitivity list to implement a combinational XOR gate for out_always_comb using the inputs a and b.
always @(*) begin
    // Implementation of XOR gate using combinational always block
    out_always_comb = a ^ b;
end

// Step 4: Implement the clocked always block
// Using the always keyword with the @(posedge clk) sensitivity list to implement a clocked XOR gate with a flip-flop for out_always_ff using the inputs a and b.
always @(posedge clk) begin
    // Implementation of XOR gate with flip-flop using clocked always block
    out_always_ff <= a ^ b;
end

endmodule