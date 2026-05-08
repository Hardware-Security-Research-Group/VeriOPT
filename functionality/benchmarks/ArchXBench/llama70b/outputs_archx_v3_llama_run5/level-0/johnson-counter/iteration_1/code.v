// Define the module and its parameters (Implementation Step 1)
module johnson_counter4 (
    input clk,  // clock input
    input rst,  // synchronous reset (active high)
    output [3:0] q  // output vector representing internal state
);

// Define the internal state registers (Implementation Step 2)
reg [3:0] state;
reg start;  // Signal to indicate the start of the counter

// Initialize the internal state (Implementation Step 4)
initial state = 4'b0000;
initial start = 1'b0;

// Define the D flip-flops with synchronous reset (Implementation Step 2)
always @(posedge clk or posedge rst) begin
    if (rst) begin  // Reset the internal state when rst is high
        // Fix: Ensure that the state is reset to 0000 when rst is high
        state <= 4'b0000;  // (Implementation Step 4)
        start <= 1'b0;  // Reset the start signal
    end else if (~start) begin
        start <= 1'b1;  // Set the start signal on the first clock edge after reset
        state <= 4'b0000;  // Keep the state unchanged on the first clock edge after reset
    end else begin
        // Fix: Update the state correctly according to the Johnson counter sequence
        // On the second clock edge after reset, update the state to 4'b0001
        if (state == 4'b0000) begin
            state <= 4'b0001;
        end else begin
            // Update the state normally
            state <= {state[2:0], ~state[3]};
        end
    end
end

// Generate the output vector (Implementation Step 5)
assign q = state;

// The counter cycles through the 8 unique states (Implementation Step 6)
// This is achieved by the feedback logic in the always block above

endmodule