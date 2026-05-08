module TopModule (
    input wire clk,    // Clock input
    input wire a,      // Input a
    input wire b,      // Input b
    output wire out_assign,     // Output for assign statement XOR
    output reg out_always_comb, // Output for combinational always block XOR
    output reg out_always_ff    // Output for clocked always block XOR
);

// Step 2: Implement XOR using an Assign Statement
// Perform XOR operation using assign statement
assign out_assign = a ^ b;

// Step 3: Implement XOR using a Combinational Always Block
// Declare reg for combinational always block output
// Use always @(*) to define combinational logic for XOR
always @(*) begin
    out_always_comb = a ^ b;
end

// Step 4: Implement XOR using a Clocked Always Block
// Declare reg for clocked always block output
// Use always @(posedge clk) to define sequential logic for XOR
always @(posedge clk) begin
    out_always_ff <= a ^ b;
end

endmodule