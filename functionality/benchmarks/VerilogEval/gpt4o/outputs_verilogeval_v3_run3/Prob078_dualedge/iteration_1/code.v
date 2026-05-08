module TopModule (
    input clk,   // Clock input
    input d,     // Data input
    output reg q // Output
);

// Temporary registers to store values on positive and negative clock edges
reg q_pos; // Stores the value of d on the positive edge of the clock
reg q_neg; // Stores the value of d on the negative edge of the clock

// Positive Edge Capture
// Fix: Capture the input 'd' into 'q_pos' on the positive edge of the clock
always @(posedge clk) begin
    q_pos <= d;
end

// Negative Edge Capture
// Fix: Capture the input 'd' into 'q_neg' on the negative edge of the clock
always @(negedge clk) begin
    q_neg <= d;
end

// Combine results from both edges
// Fix: Update 'q' on each clock edge to reflect dual-edge behavior
always @(posedge clk or negedge clk) begin
    q <= clk ? q_neg : q_pos;
end

endmodule