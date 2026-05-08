// Step 1: Define the module and parameters
module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Step 2: Initialize the counter
// Fix: Initialize the counter output q to 4'b0000
initial q = 4'b0000; // Initialize the counter to 0000

// Step 3: Implement the shift and feedback logic
// Fix: Update the counter on each clock edge by shifting the bits left and feeding back the inverted MSB to the LSB
always @(posedge clk or posedge rst) begin
    // Step 5: Implement the state sequence
    if (rst) begin // Step 7: Implement the synchronous reset
        // Reset the counter to its initial state
        q <= 4'b0000; // Explicitly set the initial value
    end else begin
        // Shift the current state left by one bit and feed back the inverted MSB to the LSB
        // Fix: Update the counter value correctly
        q <= {q[2:0], ~q[3]}; // Shift the bits left and feed back the inverted MSB to the LSB
    end
end

endmodule