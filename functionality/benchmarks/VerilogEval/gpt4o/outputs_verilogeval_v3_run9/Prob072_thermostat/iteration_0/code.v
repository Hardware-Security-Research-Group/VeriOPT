module TopModule (
    input mode,        // Input: mode (1 for heating, 0 for cooling)
    input too_cold,    // Input: too_cold signal
    input too_hot,     // Input: too_hot signal
    input fan_on,      // Input: user request to turn on the fan
    output reg heater, // Output: control for heater
    output reg aircon, // Output: control for air conditioner
    output reg fan     // Output: control for fan
);

// Implementation Step 2: Logic for Heating Mode (mode = 1)
always @(*) begin
    if (mode) begin // Check if the mode is heating
        if (too_cold) begin
            // Turn on heater and fan if too cold
            heater = 1;
            fan = 1;
        end else begin
            // Turn off heater if not too cold
            heater = 0;
            // Set fan based on user request
            fan = fan_on;
        end
        // Air conditioner is always off in heating mode
        aircon = 0;
    end
    // Implementation Step 3: Logic for Cooling Mode (mode = 0)
    else begin // Check if the mode is cooling
        if (too_hot) begin
            // Turn on air conditioner and fan if too hot
            aircon = 1;
            fan = 1;
        end else begin
            // Turn off air conditioner if not too hot
            aircon = 0;
            // Set fan based on user request
            fan = fan_on;
        end
        // Heater is always off in cooling mode
        heater = 0;
    end
end

endmodule