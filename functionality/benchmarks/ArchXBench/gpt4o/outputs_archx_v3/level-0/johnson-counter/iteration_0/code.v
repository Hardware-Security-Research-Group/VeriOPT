module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Initialize the counter
reg [3:0] q;
initial q = 4'b0000; // Initialize q to 4'b0000

// Step 2: Define the next state logic
reg [3:0] q_next;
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
        q <= q_next;
    end
end

// Step 4: Update the counter state
// This step is already implemented in the previous always block

// Step 5: Output the counter state
assign q[3:0] = q; // Output the current state q

endmodule