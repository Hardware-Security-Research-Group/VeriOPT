module TopModule (
    input clk,   // Clock input
    input d,     // Data input
    output reg q // Data output
);

// Internal registers for storing the state on positive and negative edges
reg q_pos; // Register to store value on positive edge
reg q_neg; // Register to store value on negative edge

// Positive Edge Capture
// Capture the value of 'd' on the positive edge of 'clk'
always @(posedge clk) begin
    q_pos <= d; // Store data on positive edge
end

// Negative Edge Capture
// Capture the value of 'd' on the negative edge of 'clk'
always @(negedge clk) begin
    q_neg <= d; // Store data on negative edge
end

// Fix: Update output 'q' at both edges of the clock
// This block updates 'q' to reflect the most recent change in 'd'
always @(posedge clk or negedge clk) begin
    q <= clk ? q_pos : q_neg; // Select q_pos or q_neg based on the clock state
end

endmodule