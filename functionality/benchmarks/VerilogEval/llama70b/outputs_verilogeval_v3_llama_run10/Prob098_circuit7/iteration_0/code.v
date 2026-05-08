// Step 1: Determine the State Machine
// Define the states of the state machine
parameter S0 = 2'b00; // initial state
parameter S1 = 2'b01; // output q is 1

module TopModule(
  input clk,
  input a,
  output reg q
);

// Step 2: Define the State Transition Logic
// Use a register to store the current state
reg [1:0] state; // current state (S0 or S1)
reg [1:0] counter; // counter for consecutive clock cycles

// Step 3: Implement the State Machine
// Use always block to update the state and counter
always @(posedge clk) begin
  // Step 4: Reset the State Machine
  // Reset the state machine to the initial state S0
  if (a == 1 && state == S1) begin
    state <= S0; // reset to S0
    counter <= 0; // reset counter
  end else begin
    // Step 5: Update the State and Counter
    case (state)
      S0: begin
        // Step 6: Update the Counter for S0
        if (a == 0) begin
          counter <= counter + 1; // increment counter
          if (counter == 2) begin
            state <= S1; // transition to S1
            counter <= 0; // reset counter
          end
        end else begin
          counter <= 0; // reset counter
        end
      end
      S1: begin
        // Step 7: Update the Counter for S1
        if (a == 1) begin
          counter <= counter + 1; // increment counter
          if (counter == 2) begin
            state <= S0; // transition to S0
            counter <= 0; // reset counter
          end
        end else begin
          counter <= 0; // reset counter
        end
      end
    endcase
  end
end

// Step 8: Generate the Output
// Set the output q to 1 when the current state is S1
always @(posedge clk) begin
  if (state == S1) begin
    q <= 1'b1; // set q to 1
  end else begin
    q <= 1'b0; // set q to 0
  end
end

// Step 9: Initialize the State and Counter
initial begin
  state <= S0; // initialize state to S0
  counter <= 0; // initialize counter to 0
  q <= 1'b0; // initialize q to 0
end

endmodule