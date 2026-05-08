module TopModule(
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater,
    output reg aircon,
    output reg fan
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration above)

// Step 2: Determine the control logic for the heater
// In heating mode (mode = 1), check if it is too cold (too_cold = 1)
// If it is too cold, turn on the heater (heater = 1)
// In cooling mode (mode = 0), do not turn on the heater
always @(*) begin
    // Step 2: Control logic for the heater
    if (mode == 1 && too_cold == 1) begin
        heater = 1;
    end else begin
        heater = 0;
    end
end

// Step 3: Determine the control logic for the air conditioner
// In cooling mode (mode = 0), check if it is too hot (too_hot = 1)
// If it is too hot, turn on the air conditioner (aircon = 1)
// In heating mode (mode = 1), do not turn on the air conditioner
always @(*) begin
    // Step 3: Control logic for the air conditioner
    if (mode == 0 && too_hot == 1) begin
        aircon = 1;
    end else begin
        aircon = 0;
    end
end

// Step 4: Determine the control logic for the fan
// If the heater or air conditioner is on, turn on the fan (fan = 1)
// If the user requests the fan to turn on (fan_on = 1), turn on the fan (fan = 1), even if the heater and air conditioner are off
always @(*) begin
    // Step 4: Control logic for the fan
    if (heater == 1 || aircon == 1 || fan_on == 1) begin
        fan = 1;
    end else begin
        fan = 0;
    end
end

// Step 5: Combine the control logic
// (Already done in the above always blocks)

endmodule