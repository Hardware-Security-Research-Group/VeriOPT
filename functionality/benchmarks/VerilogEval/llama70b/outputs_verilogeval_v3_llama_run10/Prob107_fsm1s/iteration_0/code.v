// Define the parameters and states
parameter B = 1'b0;
parameter A = 1'b1;

// Module declaration
module TopModule(
  input clk,
  input reset,
  input in,
  output reg out
);

// Declare the registers and wires
reg current_state; // Register to store the current state
reg next_state; // Wire to store the next state

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
  // Step 5: Implement the reset logic
  if (reset) begin
    current_state <= B; // Reset the current state to the reset state (B)
    out <= 1'b1; // Reset the output value
  end else begin
    // Step 3: Implement the state transition logic
    case (current_state)
      B: begin
        if (~in) begin
          current_state <= A; // Transition to state A if in = 0
        end else begin
          current_state <= B; // Stay in state B if in = 1
        end
      end
      A: begin
        if (~in) begin
          current_state <= B; // Transition to state B if in = 0
        end else begin
          current_state <= A; // Stay in state A if in = 1
        end
      end
    endcase
  end
end

// Step 4: Implement the output logic
always @(*) begin
  // Assign the output value based on the current state
  case (current_state)
    B: out = 1'b1; // Out = 1 for state B
    A: out = 1'b0; // Out = 0 for state A
  endcase
end

endmodule