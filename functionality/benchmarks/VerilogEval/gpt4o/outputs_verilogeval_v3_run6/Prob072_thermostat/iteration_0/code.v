module TopModule (
    input  mode,        // Mode: 1 for heating, 0 for cooling
    input  too_cold,    // Input indicating if it's too cold
    input  too_hot,     // Input indicating if it's too hot
    input  fan_on,      // Input to manually request the fan to be turned on
    output reg heater,  // Output to control the heater
    output reg aircon,  // Output to control the air conditioner
    output reg fan      // Output to control the fan
);

    // Step 4: Control Logic
    always @(*) begin
        if (mode) begin
            // Heating Mode (mode = 1)
            heater = too_cold;   // Turn on heater if too cold
            aircon = 0;          // Ensure air conditioner is off
            fan = too_cold || fan_on; // Turn on fan if heater is on or fan_on is requested
        end else begin
            // Cooling Mode (mode = 0)
            aircon = too_hot;    // Turn on air conditioner if too hot
            heater = 0;          // Ensure heater is off
            fan = too_hot || fan_on; // Turn on fan if aircon is on or fan_on is requested
        end
    end

endmodule