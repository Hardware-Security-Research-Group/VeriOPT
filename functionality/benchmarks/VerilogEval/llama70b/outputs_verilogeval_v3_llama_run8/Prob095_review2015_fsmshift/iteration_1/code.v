module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// Fix 1: Use a separate counter to count the number of clock cycles since reset
reg [1:0] counter; // Synchronized counter

// Fix 2: Use a separate always block to handle the reset logic
always @(posedge clk) begin
    // Fix 3: Reset the counter and assert shift_ena when reset is high
    if (reset) begin // Reset is active high
        counter <= 0; // Reset the counter
        shift_ena <= 1; // Assert shift_ena on reset
    end else if (counter < 4) begin // Counter is less than 4
        // Fix 4: Increment the counter and assert shift_ena for 4 clock cycles
        counter <= counter + 1; // Increment the counter
        shift_ena <= 1; // Assert shift_ena for 4 clock cycles
    end else begin
        // Fix 5: Deassert shift_ena after 4 clock cycles
        shift_ena <= 0; // Deassert shift_ena after 4 clock cycles
    end
end

// Fix 6: Add an initial block to initialize the counter and shift_ena
initial begin
    counter <= 0; // Initialize the counter
    shift_ena <= 0; // Deassert shift_ena initially
end

endmodule