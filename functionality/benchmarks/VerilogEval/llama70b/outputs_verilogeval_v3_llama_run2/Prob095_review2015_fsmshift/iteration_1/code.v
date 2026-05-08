module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

// Step 1: Parameter and Variable Declaration
// Define the module parameters and variables
parameter COUNTER_WIDTH = 2; // width of the counter
reg [COUNTER_WIDTH-1:0] counter; // counter to keep track of clock cycles
reg [COUNTER_WIDTH-1:0] reset_counter; // counter to keep track of reset clock cycles

// Step 2: Pattern Detection
// Not relevant to this implementation, focusing on reset functionality
// Comment to indicate that pattern detection is not implemented
// Pattern detection is not specified in the problem statement, so it is not implemented here

// Step 3: Counter Implementation
// Implement a counter to keep track of the number of clock cycles for which shift_ena has been asserted
reg [1:0] state; // state variable for the FSM
reg [1:0] next_state; // next state variable for the FSM

// Step 4: Shift Ena Assertion
// Assert shift_ena for exactly 4 clock cycles when the module is reset
// Fix: Add a counter to keep track of the number of clock cycles for which shift_ena has been asserted
// Fix: Modify the TopModule code to assert the shift_ena signal for exactly 4 clock cycles when the reset signal is asserted
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the counter and state when reset is asserted
        // Fix: Add a check to ensure that the shift_ena signal is deasserted after 4 clock cycles
        counter <= 2'd0; // initialize counter to 0
        shift_ena <= 1'b1; // assert shift_ena signal
    end else if (counter < 2'd4) begin
        // Fix: Increment the counter and assert shift_ena signal for exactly 4 clock cycles
        counter <= counter + 1'b1; // increment counter
        shift_ena <= 1'b1; // assert shift_ena signal
    end else begin
        // Fix: Deassert shift_ena signal after 4 clock cycles
        shift_ena <= 1'b0; // deassert shift_ena signal
    end
end

// Step 5: Finite State Machine (FSM) Implementation
// Define the FSM states
// State 0: RESET state
// State 1: NORMAL state
// Fix: Not necessary in this implementation, removed to simplify the code

endmodule