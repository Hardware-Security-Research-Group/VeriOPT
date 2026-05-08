module TopModule (
    input  wire clk,        // Input clock signal
    input  wire a,          // Input signal a
    input  wire b,          // Input signal b
    output wire out_assign, // Output for assign statement XOR
    output reg  out_always_comb, // Output for always_comb block XOR
    output reg  out_always_ff    // Output for always_ff block XOR
);

// Step 2: Assign Statement for XOR Operation
// 2a: Use an assign statement to implement XOR on inputs a and b
assign out_assign = a ^ b; // 2b: Assign result to out_assign

// Step 3: Combinational Always Block for XOR Operation
always @(*) begin
    // 3a: Declare always_comb block for combinational logic
    // 3b: Perform XOR operation on inputs a and b
    out_always_comb = a ^ b; // 3c: Assign result to out_always_comb
end

// Step 4: Clocked Always Block for XOR Operation
always @(posedge clk) begin
    // 4a: Declare always_ff block triggered on posedge of clk
    // 4b: Perform XOR operation on inputs a and b
    out_always_ff <= a ^ b; // 4c: Assign result to out_always_ff
end

// Step 5: End the Module
// 5a: Properly end the module with endmodule keyword

endmodule