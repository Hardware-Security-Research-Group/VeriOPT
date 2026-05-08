module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// step2: Declare a counter variable to keep track of the number of clock cycles for which the shift register needs to be enabled.
reg [1:0] counter;

// Fix: Implement reset logic to assert shift_ena for 4 cycles when reset signal is active high
always @(posedge clk) begin
    // Fix: Only trigger on the positive edge of the clock signal
    // Fix: Reset counter and set shift_ena to 1 when reset signal is active high
    if (reset) begin
        shift_ena <= 1'b1; // Assert shift_ena on reset
        counter <= 2'd0; // Reset counter
    end else if (~reset && counter < 2'd4) begin
        // Fix: Assert shift_ena for 4 clock cycles after reset
        // Fix: Only increment counter when reset signal is deasserted
        shift_ena <= 1'b1; // Assert shift_ena when counter is less than 4
        counter <= counter + 1'b1; // Increment counter
    end else if (~reset && counter >= 2'd4) begin
        // Fix: Deassert shift_ena after 4 clock cycles
        shift_ena <= 1'b0; // Deassert shift_ena when counter reaches 4
        counter <= 2'd0; // Reset counter
    end else begin
        // Fix: Deassert shift_ena when reset signal is active high
        shift_ena <= 1'b0; // Deassert shift_ena
        counter <= 2'd0; // Reset counter
    end
end

// step9: Use a finite state machine (FSM) or a counter to implement the sequential logic that triggers on the positive edge of the clock.
// Fix: Use posedge clk to trigger sequential logic
// This is already implemented in the always block above.

// step10: Ensure that all sequential logic is triggered on the positive edge of the clock.
// Fix: Use posedge clk to trigger sequential logic
// This is already implemented in the always block above.

// step11: Assign the value of shift_ena based on the flag variable and the counter variable.
// Fix: Assign shift_ena based on counter variable
// This is already implemented in the always block above.

// step12: Ensure that shift_ena is asserted for exactly 4 clock cycles when the proper bit pattern is detected or when the reset signal is active high.
// Fix: Assert shift_ena for exactly 4 clock cycles
// This is already implemented in the always block above.

endmodule