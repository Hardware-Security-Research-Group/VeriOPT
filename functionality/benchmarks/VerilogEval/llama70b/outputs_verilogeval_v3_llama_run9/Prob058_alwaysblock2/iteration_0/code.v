// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input a,
    input b,
    output out_assign,
    output out_always_comb,
    output reg out_always_ff
);

// Step 2: Implement the XOR gate using an assign statement
// This step implements the XOR gate for output out_assign
assign out_assign = a ^ b; // Using the XOR operator (^) to implement the XOR gate

// Step 3: Implement the XOR gate using a combinational always block
// This step implements the XOR gate for output out_always_comb
always @(*) begin
    // Implement the XOR gate for output out_always_comb
    out_always_comb = a ^ b; // Using the XOR operator (^) to implement the XOR gate
end

// Step 4: Implement the XOR gate using a clocked always block
// This step implements the XOR gate for output out_always_ff
always @(posedge clk) begin
    // Implement the XOR gate for output out_always_ff
    out_always_ff <= a ^ b; // Using the XOR operator (^) to implement the XOR gate
end

endmodule