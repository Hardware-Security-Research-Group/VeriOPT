module TopModule (
    input mode,       // Mode of operation: 1 for heating, 0 for cooling
    input too_cold,   // Signal indicating if it is too cold (only relevant in heating mode)
    input too_hot,    // Signal indicating if it is too hot (only relevant in cooling mode)
    input fan_on,     // Manual control for turning the fan on
    output reg heater, // Control signal for the heater
    output reg aircon, // Control signal for the air conditioner
    output reg fan     // Control signal for the fan
);

// Step 2: Logic for Heating Mode
always @(*) begin
    if (mode == 1) begin
        // Heating mode logic
        if (too_cold) begin
            // Turn on heater when too cold
            heater = 1;
        end else begin
            // Turn off heater when not too cold
            heater = 0;
        end
        // Ensure air conditioner is off in heating mode
        aircon = 0;
    end else begin
        // Step 3: Logic for Cooling Mode
        // Cooling mode logic
        if (too_hot) begin
            // Turn on air conditioner when too hot
            aircon = 1;
        end else begin
            // Turn off air conditioner when not too hot
            aircon = 0;
        end
        // Ensure heater is off in cooling mode
        heater = 0;
    end
    // Step 4: Fan Control Logic
    if (heater || aircon || fan_on) begin
        // Turn on fan if heater or aircon is on, or if manually requested
        fan = 1;
    end else begin
        // Turn off fan otherwise
        fan = 0;
    end
end

endmodule