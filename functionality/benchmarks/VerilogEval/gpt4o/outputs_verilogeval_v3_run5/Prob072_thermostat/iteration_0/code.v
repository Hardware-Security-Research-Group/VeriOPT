module TopModule (
    input mode,       // Mode input: 1 for heating, 0 for cooling
    input too_cold,   // Input signal: 1 if it's too cold
    input too_hot,    // Input signal: 1 if it's too hot
    input fan_on,     // Input signal: 1 to turn on the fan manually
    output reg heater, // Output signal: 1 to turn on the heater
    output reg aircon, // Output signal: 1 to turn on the air conditioner
    output reg fan     // Output signal: 1 to turn on the fan
);

always @(*) begin
    // Step 2: Heating Mode Logic
    if (mode == 1) begin // Heating mode logic
        // Heater Control
        if (too_cold) begin
            heater = 1; // Turn on the heater
        end else begin
            heater = 0; // Turn off the heater
        end
        // Air Conditioner Control
        aircon = 0; // Ensure air conditioner is off
    end
    // Step 3: Cooling Mode Logic
    else begin // Cooling mode logic
        // Air Conditioner Control
        if (too_hot) begin
            aircon = 1; // Turn on the air conditioner
        end else begin
            aircon = 0; // Turn off the air conditioner
        end
        // Heater Control
        heater = 0; // Ensure heater is off
    end

    // Step 4: Fan Control Logic
    if (heater || aircon || fan_on) begin
        fan = 1; // Turn on the fan
    end else begin
        fan = 0; // Turn off the fan
    end
end

endmodule