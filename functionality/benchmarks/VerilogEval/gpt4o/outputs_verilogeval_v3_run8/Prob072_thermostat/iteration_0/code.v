module TopModule (
    input wire mode,       // Input: mode (1 = heating, 0 = cooling)
    input wire too_cold,   // Input: too_cold signal
    input wire too_hot,    // Input: too_hot signal
    input wire fan_on,     // Input: user request to turn on fan
    output reg heater,     // Output: heater control
    output reg aircon,     // Output: air conditioner control
    output reg fan         // Output: fan control
);

// Step 3: Logic for Heating Mode (mode = 1)
always @(*) begin
    if (mode == 1) begin
        // Heating mode
        heater = too_cold ? 1 : 0; // Turn on heater if too_cold is 1
        aircon = 0;                // Aircon should be off in heating mode
        fan = (heater || fan_on);  // Fan on if heater is on or fan_on is 1
    end
    else begin
        // Step 4: Logic for Cooling Mode (mode = 0)
        heater = 0;                // Heater should be off in cooling mode
        aircon = too_hot ? 1 : 0;  // Turn on aircon if too_hot is 1
        fan = (aircon || fan_on);  // Fan on if aircon is on or fan_on is 1
    end
end

endmodule