module TopModule (
    input  mode,     // Input: mode (1 for heating, 0 for cooling)
    input  too_cold, // Input: too_cold indicator
    input  too_hot,  // Input: too_hot indicator
    input  fan_on,   // Input: request to turn on the fan
    output reg heater, // Output: heater control
    output reg aircon, // Output: air conditioning control
    output reg fan     // Output: fan control
);

always @(*) begin
    // Step 1: Initialize outputs to default values
    heater = 0;
    aircon = 0;
    fan = 0;

    // Step 2: Mode Handling
    if (mode == 1) begin
        // Step 3: Heating Mode Logic
        if (too_cold) begin
            heater = 1; // Turn on heater when too cold
            fan = 1;    // Turn on fan to circulate air
        end
    end else if (mode == 0) begin
        // Step 4: Cooling Mode Logic
        if (too_hot) begin
            aircon = 1; // Turn on air conditioner when too hot
            fan = 1;    // Turn on fan to circulate air
        end
    end

    // Step 5: Fan Control Logic
    if (fan_on) begin
        fan = 1; // Ensure fan is on if requested by fan_on
    end
end

endmodule