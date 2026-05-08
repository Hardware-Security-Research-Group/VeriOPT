module TopModule (
    input clk,   // Clock input
    input d,     // Data input
    output q     // Data output
);

// Internal registers for storing the state on positive and negative edges
reg q_pos; // Register to store value on positive edge
reg q_neg; // Register to store value on negative edge

// Step 3: Positive Edge Capture
// Capture the value of 'd' on the positive edge of 'clk'
always @(posedge clk) begin
    q_pos <= d;
end

// Step 4: Negative Edge Capture
// Capture the value of 'd' on the negative edge of 'clk'
always @(negedge clk) begin
    q_neg <= d;
end

// Step 5 & 6: Multiplexer Logic and Assign Output
// Use a multiplexer to select between q_pos and q_neg based on the clock state
assign q = clk ? q_neg : q_pos; // When clk is high, output q_neg; when clk is low, output q_pos

endmodule