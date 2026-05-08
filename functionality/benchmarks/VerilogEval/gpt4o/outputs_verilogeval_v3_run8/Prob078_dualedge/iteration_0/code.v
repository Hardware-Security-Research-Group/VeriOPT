module TopModule (
    input clk,
    input d,
    output reg q
);

// Registers to capture data on positive and negative edges of the clock
reg q_pos;
reg q_neg;

// Step 3: Positive Edge Clock Logic
// Capture the input 'd' on the positive edge of the clock
always @(posedge clk) begin
    q_pos <= d;  // Store the value of 'd' at the rising edge of 'clk'
end

// Step 4: Negative Edge Clock Logic
// Capture the input 'd' on the negative edge of the clock
always @(negedge clk) begin
    q_neg <= d;  // Store the value of 'd' at the falling edge of 'clk'
end

// Step 5: Combining Results
// Combine the results from both edges to simulate dual-edge triggering
always @(*) begin
    q = (clk) ? q_pos : q_neg;  // Output the appropriate value based on the clock phase
end

endmodule