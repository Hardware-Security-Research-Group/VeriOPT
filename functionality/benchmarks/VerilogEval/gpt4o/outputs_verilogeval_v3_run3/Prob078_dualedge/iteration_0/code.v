module TopModule (
    input clk,   // Clock input
    input d,     // Data input
    output reg q // Output
);

// Temporary registers to store values on positive and negative clock edges
reg q_pos; // Stores the value of d on the positive edge of the clock
reg q_neg; // Stores the value of d on the negative edge of the clock

// Positive Edge Capture
// Step 2: Capture the input 'd' into 'q_pos' on the positive edge of the clock
always @(posedge clk) begin
    q_pos <= d;
end

// Negative Edge Capture
// Step 3: Capture the input 'd' into 'q_neg' on the negative edge of the clock
always @(negedge clk) begin
    q_neg <= d;
end

// Output Logic
// Step 4: Combine 'q_pos' and 'q_neg' to determine the output 'q'
// Step 5: Assign 'q' based on the last clock edge capture
always @(*) begin
    q = clk ? q_neg : q_pos; // Use the latest clock edge value
end

endmodule