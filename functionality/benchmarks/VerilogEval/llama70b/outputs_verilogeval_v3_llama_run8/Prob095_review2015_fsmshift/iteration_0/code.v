module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Define the module interface
// Module name is TopModule with input ports clk and reset, and output port shift_ena

// Step 2: Determine the reset behavior
// When reset is high, assert shift_ena for exactly 4 clock cycles
reg [1:0] counter; // Counter to count the number of clock cycles since reset

// Step 3: Implement the reset logic
// Use a counter to count the number of clock cycles since the reset signal was asserted
always @(posedge clk) begin
    // Step 4: Implement the normal operation logic
    // When reset is low, the module should not assert shift_ena unless a specific bit pattern is detected
    if (reset) begin // Reset is active high
        // Step 5: Implement the counter logic
        // Use a 2-bit counter to count the number of clock cycles since the reset signal was asserted
        counter <= 0; // Reset the counter
        shift_ena <= 1; // Assert shift_ena on reset
    end else if (counter < 4) begin // Counter is less than 4
        counter <= counter + 1; // Increment the counter
        shift_ena <= 1; // Assert shift_ena for 4 clock cycles
    end else begin
        shift_ena <= 0; // Deassert shift_ena after 4 clock cycles
    end
end

// Step 6: Combine the logic
// Use combinational logic to combine the reset logic, counter logic, and normal operation logic to generate the shift_ena signal
// No additional combinational logic is needed as the sequential logic already implements the required behavior

endmodule