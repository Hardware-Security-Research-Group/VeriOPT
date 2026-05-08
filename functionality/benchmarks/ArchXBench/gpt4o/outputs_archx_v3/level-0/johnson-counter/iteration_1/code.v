module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q // Declare q as a reg here instead of inside the module
);

// Step 1: Initialize the counter
// We can initialize q here directly
initial q = 4'b0000; // Initialize q to 4'b0000

// Step 2: Define the next state logic
reg [3:0] q_next; // q_next stores the next state of the counter
always @(*) begin
    // Shift the current state one bit to the left
    q_next[3:1] = q[2:0]; // Shift q one bit to the left
    // Feed back the inverted MSB to the LSB
    q_next[0] = ~q[3]; // Feed back the inverted MSB to the LSB
end

// Step 3: Implement the synchronous reset
always @(posedge clk) begin
    if (rst) begin
        // Reset q to 4'b0000 on rising edge of clk when rst is high
        q <= 4'b0000;
    end else begin
        // Update q with the next state q_next on rising edge of clk
        q <= q_next; // Update q with the next state
    end
end

// Step 4: Update the counter state
// This step is already implemented in the previous always block

// Step 5: Output the counter state
// This step is already implemented by the output declaration

// The counter cycles through 8 unique states: 0000, 0001, 0011, 0111, 1111, 1110, 1100, 1000
endmodule