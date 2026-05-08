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
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the counter and state when reset is asserted
        // Step 5: Finite State Machine (FSM) Implementation
        // Define the FSM states
        // State 0: RESET state
        // State 1: NORMAL state
        state <= 2'd0; // initialize state to RESET state
        counter <= 2'd0; // reset counter
        reset_counter <= 2'd0; // reset reset counter
    end else begin
        // Step 6: Counter Reset
        // Check if reset signal is active high synchronous
        // If reset signal is active high, reset the counter and state
        case (state)
            2'd0: begin
                // State 0: RESET state, assert shift_ena and increment counter
                shift_ena <= 1'b1;
                if (counter < 2'd4) begin
                    counter <= counter + 1'b1;
                    state <= 2'd0;
                end else begin
                    // Deassert shift_ena after 4 clock cycles
                    shift_ena <= 1'b0;
                    state <= 2'd1;
                end
            end
            2'd1: begin
                // State 1: NORMAL state, keep shift_ena deasserted
                shift_ena <= 1'b0;
            end
        endcase
    end
end

endmodule