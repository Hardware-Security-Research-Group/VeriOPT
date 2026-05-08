// Step 1: Declare the module
module TopModule(
    input clk,
    input a,
    input b,
    output reg out_assign,
    output reg out_always_comb,
    output reg out_always_ff
);

// Step 2: XOR gate using assign statement
// Implement an XOR gate using an assign statement to produce the output out_assign
assign out_assign = a ^ b; // out_assign = a XOR b

// Step 3: XOR gate using combinational always block
// Implement an XOR gate using a combinational always block to produce the output out_always_comb
always @(*) begin
    // out_always_comb = a XOR b
    out_always_comb = a ^ b; // Fix: out_always_comb is declared as reg, so it can be assigned a value
end

// Step 4: XOR gate using clocked always block
// Implement an XOR gate using a clocked always block to produce the output out_always_ff
always @(posedge clk) begin
    // out_always_ff = a XOR b (delayed by one clock cycle)
    out_always_ff <= a ^ b; // Fix: out_always_ff is declared as reg, so it can be assigned a value
end

endmodule