// Module Declaration
module TopModule(
    input clk,  // clock signal
    input a,    // input a
    input b,    // input b
    output reg out_assign,  // output of assign statement
    output reg out_always_comb,  // output of combinational always block
    output reg out_always_ff  // output of clocked always block
);

// Step 2: XOR Gate using Assign Statement
// Implement an XOR gate using a continuous assignment statement
// Fix: No changes needed here
assign out_assign = a ^ b;  // XOR operation between inputs a and b

// Step 3: XOR Gate using Combinational Always Block
// Implement an XOR gate using a combinational always block
// Fix: Changed out_always_comb from wire to reg in the module declaration
always @(*) begin
    // XOR operation between inputs a and b
    out_always_comb = a ^ b;
end

// Step 4: XOR Gate using Clocked Always Block
// Implement an XOR gate using a clocked always block
// Fix: No changes needed here
always @(posedge clk) begin
    // XOR operation between inputs a and b
    out_always_ff <= a ^ b;
end

// No additional code needed for Step 5: Sequential Logic, as it's handled by the always @(posedge clk) block

endmodule