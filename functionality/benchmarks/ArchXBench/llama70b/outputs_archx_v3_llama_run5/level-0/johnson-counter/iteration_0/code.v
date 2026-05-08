// Define the module and its parameters (Implementation Step 1)
module johnson_counter4 (
    input clk,  // clock input
    input rst,  // synchronous reset (active high)
    output [3:0] q  // output vector representing internal state
);

// Define the internal state registers (Implementation Step 2)
reg [3:0] state;

// Initialize the internal state (Implementation Step 4)
initial state = 4'b0000;

// Define the D flip-flops with synchronous reset (Implementation Step 2)
always @(posedge clk or posedge rst) begin
    if (rst) begin  // Reset the internal state when rst is high
        state <= 4'b0000;  // (Implementation Step 4)
    end else begin
        // Shift the output of each D flip-flop to the left and feed back the inverted output of the last D flip-flop to the first D flip-flop (Implementation Step 3)
        state <= {state[2:0], ~state[3]};
    end
end

// Generate the output vector (Implementation Step 5)
assign q = state;

// The counter cycles through the 8 unique states (Implementation Step 6)
// This is achieved by the feedback logic in the always block above

endmodule