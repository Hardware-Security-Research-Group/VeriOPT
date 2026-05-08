// Module TopModule: implements a sequential circuit
module TopModule(
  input clk,
  input a,
  output reg q
);

// Define the states of the state machine
parameter S0 = 2'b00; // initial state
parameter S1 = 2'b01; // output q is 1

// Declare the state and counter variables
reg [1:0] state; // current state (S0 or S1)
reg [1:0] counter; // counter for consecutive clock cycles

// Fix: Added initial block to initialize variables
// This ensures that the state and counter are reset to 0 at the start of the simulation
initial begin
  state = S0; // initialize state to S0
  counter = 0; // initialize counter to 0
  q = 1'b0; // initialize q to 0
end

// Implement the state machine logic
// Fix: Simplified the state transition logic to only consider the current state and input a
always @(posedge clk) begin
  case (state)
    S0: begin
      // Fix: Increment the counter when a is 0
      if (a == 0) begin
        counter <= counter + 1; // increment counter
        // Fix: Transition to S1 when counter reaches 2
        if (counter == 2) begin
          state <= S1; // transition to S1
          counter <= 0; // reset counter
          q <= 1'b1; // set q to 1
        end
      end else begin
        // Fix: Reset the counter when a is 1
        counter <= 0; // reset counter
      end
    end
    S1: begin
      // Fix: Increment the counter when a is 1
      if (a == 1) begin
        counter <= counter + 1; // increment counter
        // Fix: Transition to S0 when counter reaches 2
        if (counter == 2) begin
          state <= S0; // transition to S0
          counter <= 0; // reset counter
          q <= 1'b0; // reset q
        end
      end else begin
        // Fix: Reset the counter when a is 0
        counter <= 0; // reset counter
      end
    end
  endcase
end

endmodule