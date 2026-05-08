module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Define a variable to store the next state of the counter
reg [3:0] next_q;

// Step 3: Implement the counter logic
// Using a combinational logic to calculate the next state of the counter
always @(*) begin
    // Implement the counter logic and reset logic
    // Fix: Make the reset synchronous by checking it at the same time as the counter logic
    if (reset) begin
        // Fix: Reset the counter to 0 when the reset signal is active high
        next_q = 4'd0; 
    end else if (q == 4'd9) begin
        // Fix: Reset the counter to 0 when it reaches 9
        next_q = 4'd0; 
    end else begin
        // Fix: Increment the counter
        next_q = q + 1; 
    end
end

// Step 5: Implement the sequential logic
// Update the output at the end of the clock cycle
always @(posedge clk) begin
    // Fix: Update the output with the next state of the counter
    q <= next_q;
end

endmodule