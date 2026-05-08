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

// Initialize the state, counter, and output q
// Fix: Added initial block to initialize variables
initial begin
  state = S0; // initialize state to S0
  counter = 0; // initialize counter to 0
  q = 1'b0; // initialize q to 0
end

// Implement the state machine logic
always @(posedge clk) begin
  // Fix: Removed the condition for a == 1 && state == S1
  //      and instead used a case statement to handle the state transitions
  case (state)
    S0: begin
      if (a == 0) begin
        // Increment the counter when a is 0
        counter <= counter + 1; 
        // Transition to S1 when counter reaches 2
        if (counter == 2) begin
          state <= S1; // transition to S1
          counter <= 0; // reset counter
          q <= 1'b1; // set q to 1
        end
      end else begin
        // Reset the counter when a is 1
        counter <= 0; 
      end
    end
    S1: begin
      if (a == 1) begin
        // Increment the counter when a is 1
        counter <= counter + 1; 
        // Transition to S0 when counter reaches 2
        if (counter == 2) begin
          state <= S0; // transition to S0
          counter <= 0; // reset counter
          q <= 1'b0; // reset q
        end
      end else begin
        // Reset the counter when a is 0
        counter <= 0; 
      end
    end
  endcase
end

endmodule