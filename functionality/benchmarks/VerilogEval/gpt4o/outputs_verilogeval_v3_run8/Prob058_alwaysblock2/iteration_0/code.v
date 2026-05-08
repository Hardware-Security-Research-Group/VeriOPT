module TopModule (
    input clk,         // Clock input
    input a,           // Input a
    input b,           // Input b
    output out_assign, // Output for assign statement
    output reg out_always_comb, // Output for combinational always block
    output reg out_always_ff    // Output for clocked always block
);

// Step 2: Implement XOR with Assign Statement
// Use an assign statement to directly compute XOR of a and b
assign out_assign = a ^ b;

// Step 3: Implement XOR with Combinational Always Block
// Declare a combinational always block to compute XOR of a and b
always @* begin
    out_always_comb = a ^ b;
end

// Step 4: Implement XOR with Clocked Always Block
// Declare a clocked always block to compute XOR of a and b with a flip-flop
always @(posedge clk) begin
    out_always_ff <= a ^ b;
end

endmodule