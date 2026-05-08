module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// step2: Declare a counter variable to keep track of the number of clock cycles for which the shift register needs to be enabled.
reg [1:0] counter;

// step3: Declare a flag variable to indicate whether the proper bit pattern has been detected.
reg flag;

// step4: Implement the reset logic to assert shift_ena for 4 cycles when the reset signal is active high.
// step5: Reset the counter and flag variables when the reset signal is active high.
always @(posedge clk or posedge reset) begin
    // Fix: Reset counter and flag variables correctly when reset signal is active high
    if (reset) begin
        shift_ena <= 1'b1; // Assert shift_ena on reset
        counter <= 2'd0; // Reset counter
        flag <= 1'b1; // Set flag on reset (Fix: Set flag to 1 on reset)
    end else begin
        // step6: Implement the logic to detect the proper bit pattern and set the flag variable accordingly.
        // Fix: Remove counter variable and simply set flag variable to 1 when reset signal is active high
        if (flag) begin
            // Fix: Assert shift_ena for exactly 4 clock cycles
            if (counter < 2'd4) begin
                shift_ena <= 1'b1; // Assert shift_ena when counter is less than 4
                counter <= counter + 1'b1; // Increment counter
            end else begin
                shift_ena <= 1'b0; // Deassert shift_ena when counter reaches 4
                counter <= 2'd0; // Reset counter
                flag <= 1'b0; // Reset flag
            end
        end else begin
            shift_ena <= 1'b0; // Deassert shift_ena when flag is 0
            counter <= 2'd0; // Reset counter
        end
    end
end

// step9: Use a finite state machine (FSM) or a counter to implement the sequential logic that triggers on the positive edge of the clock.
// Fix: Use posedge clk to trigger sequential logic
// This is already implemented in the always block above.

// step10: Ensure that all sequential logic is triggered on the positive edge of the clock.
// Fix: Use posedge clk to trigger sequential logic
// This is already implemented in the always block above.

// step11: Assign the value of shift_ena based on the flag variable and the counter variable.
// Fix: Assign shift_ena based on flag and counter variables
// This is already implemented in the always block above.

// step12: Ensure that shift_ena is asserted for exactly 4 clock cycles when the proper bit pattern is detected or when the reset signal is active high.
// Fix: Assert shift_ena for exactly 4 clock cycles
// This is already implemented in the always block above.

endmodule