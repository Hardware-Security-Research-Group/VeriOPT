module TopModule(
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater,
    output reg aircon,
    output reg fan
);

// Implementation Step 1: Mode-Based Control
// Check the mode input to determine whether the thermostat is in heating or cooling mode
// Based on the mode, decide which temperature sensor (too_cold or too_hot) to use for controlling the heater or air conditioner
always @(*) begin
    // Implementation Step 2: Heater Control
    // In heating mode (mode = 1), check the too_cold input to determine whether to turn on the heater
    if (mode == 1'b1) begin
        // If too_cold is high, set heater to 1; otherwise, set heater to 0
        heater = too_cold;
        // Do not use the air conditioner in heating mode
        aircon = 1'b0;
    end
    // Implementation Step 3: Air Conditioner Control
    // In cooling mode (mode = 0), check the too_hot input to determine whether to turn on the air conditioner
    else if (mode == 1'b0) begin
        // If too_hot is high, set aircon to 1; otherwise, set aircon to 0
        aircon = too_hot;
        // Do not turn on the heater in cooling mode
        heater = 1'b0;
    end
    // Implementation Step 4: Fan Control
    // Check the fan_on input to determine whether to turn on the fan regardless of the heater and air conditioner status
    // If heater or aircon is high, set fan to 1 to circulate the air
    fan = (heater || aircon) || fan_on;
end

endmodule