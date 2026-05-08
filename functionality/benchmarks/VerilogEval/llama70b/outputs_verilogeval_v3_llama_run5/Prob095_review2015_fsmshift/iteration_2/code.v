module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Define the Module and Ports
// Module name is TopModule with input ports clk and reset, and output port shift_ena

// Step 2: Determine the Reset Behavior
// When reset is high, assert shift_ena for exactly 4 clock cycles
reg [1:0] reset_counter; // counter to count the number of clock cycles since reset was asserted
reg reset_detected; // flag to detect when reset is asserted
reg [1:0] state; // state register

// Step 3: Implement the Reset Counter
// The counter should be reset to 0 when reset is deasserted
always @(posedge clk) begin
    // Step 3: Implement the Reset Counter
    case (state)
        2'd0: begin // idle state
            if (reset) begin
                // Fix: Transition to reset state when reset is asserted
                state <= 2'd1; 
                reset_counter <= 2'd0; // Fix: Reset the reset_counter to 0
                reset_detected <= 1'b1; // Fix: Set reset_detected to 1
                shift_ena <= 1'b1; // Fix: Assert shift_ena when reset is asserted
            end else begin
                // Fix: Deassert shift_ena in idle state
                shift_ena <= 1'b0;
            end
        end
        2'd1: begin // reset state
            if (reset_counter < 2'd4) begin
                // Fix: Increment reset_counter for exactly 4 clock cycles
                reset_counter <= reset_counter + 1'b1;
                shift_ena <= 1'b1; // Fix: Assert shift_ena for exactly 4 clock cycles
            end else if (reset) begin
                // Fix: Stay in reset state if reset is still asserted
                state <= 2'd1;
            end else begin
                // Fix: Reset reset_detected to 0 when reset is deasserted
                reset_detected <= 1'b0; 
                shift_ena <= 1'b0; // Fix: Deassert shift_ena after 4 clock cycles
                state <= 2'd0; // Fix: Transition to idle state
            end
        end
    endcase
end

// Fix: Handle the case when reset is deasserted after 4 clock cycles
// This is handled in the state machine above

// Fix: Implement a state machine to manage the reset and shift enable logic
// This is implemented in the always block above

endmodule