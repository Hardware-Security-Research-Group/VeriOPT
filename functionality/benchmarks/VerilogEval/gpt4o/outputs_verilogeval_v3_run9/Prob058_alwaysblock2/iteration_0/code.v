module TopModule (
    input  wire clk,      // Clock signal for sequential logic
    input  wire a,        // Input signal a
    input  wire b,        // Input signal b
    output wire out_assign,      // Output for XOR using assign statement
    output reg  out_always_comb, // Output for XOR using combinational always block
    output reg  out_always_ff    // Output for XOR using clocked always block
);

// Step 1: Implement XOR using assign statement
// This directly assigns the result of a XOR b to out_assign
assign out_assign = a ^ b;

// Step 2: Implement XOR using combinational always block
// This always block is triggered by changes in a or b
always @(*) begin
    // Compute a XOR b and assign to out_always_comb
    out_always_comb = a ^ b;
end

// Step 3: Implement XOR using clocked always block
// This always block is triggered by the positive edge of the clock
always @(posedge clk) begin
    // Compute a XOR b and assign to out_always_ff with a clock delay
    out_always_ff <= a ^ b;
end

endmodule