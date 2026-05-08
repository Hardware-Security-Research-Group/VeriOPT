module TopModule(
    input mode,      // Input to determine the thermostat mode (1 for heating, 0 for cooling)
    input too_cold,  // Input to signal if the temperature is too cold
    input too_hot,   // Input to signal if the temperature is too hot
    input fan_on,    // Input to manually turn on the fan
    output reg heater, // Output to control the heater
    output reg aircon, // Output to control the air conditioner
    output reg fan     // Output to control the fan
);

// Step 4: Logic for Heater Control (Heating Mode)
// When mode = 1 (heating mode), turn on the heater if it's too cold
always @(*) begin
    if (mode == 1) begin
        if (too_cold == 1) begin
            heater = 1;
        end else begin
            heater = 0;
        end
    end else begin
        heater = 0; // Ensure heater is off in cooling mode
    end
end

// Step 5: Logic for Air Conditioner Control (Cooling Mode)
// When mode = 0 (cooling mode), turn on the air conditioner if it's too hot
always @(*) begin
    if (mode == 0) begin
        if (too_hot == 1) begin
            aircon = 1;
        end else begin
            aircon = 0;
        end
    end else begin
        aircon = 0; // Ensure air conditioner is off in heating mode
    end
end

// Step 6: Logic for Fan Control
// Turn on the fan if the heater or air conditioner is on, or if fan_on is requested
always @(*) begin
    if (heater == 1 || aircon == 1 || fan_on == 1) begin
        fan = 1;
    end else begin
        fan = 0;
    end
end

endmodule