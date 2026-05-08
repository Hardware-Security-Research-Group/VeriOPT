// Step 1: Define the module and parameters
module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Step 2: Initialize the counter
// Fix: Initialize the counter output q to 4'b0000
// Declare a register to hold the counter value and initialize it to 4'b0000
reg [3:0] counter_state = 4'b0000; // Initialize the counter to 0000

// Step 3: Implement the shift and feedback logic
// Fix: Update the counter on each clock edge by shifting the bits left and feeding back the inverted MSB to the LSB
always @(posedge clk or posedge rst) begin
    // Step 5: Implement the state sequence
    if (rst) begin // Step 7: Implement the synchronous reset
        // Reset the counter to its initial state
        counter_state <= 4'b0000; // Explicitly set the initial value
    end else begin
        // Fix: Update the counter state using a case statement to ensure correct state transitions
        case (counter_state)
            4'b0000: counter_state <= 4'b0001; // Transition from 0000 to 0001
            4'b0001: counter_state <= 4'b0011; // Transition from 0001 to 0011
            4'b0011: counter_state <= 4'b0111; // Transition from 0011 to 0111
            4'b0111: counter_state <= 4'b1111; // Transition from 0111 to 1111
            4'b1111: counter_state <= 4'b1110; // Transition from 1111 to 1110
            4'b1110: counter_state <= 4'b1100; // Transition from 1110 to 1100
            4'b1100: counter_state <= 4'b1000; // Transition from 1100 to 1000
            4'b1000: counter_state <= 4'b0000; // Transition from 1000 to 0000 (wrap around)
            default: counter_state <= 4'b0000; // Default case to handle any unexpected states
        endcase
    end
end

// Step 6: Define the output logic
// Fix: Assign the counter value to the output q
assign q = counter_state; // Assign the counter value to the output

endmodule