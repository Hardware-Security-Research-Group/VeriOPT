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
// (Already done in the module declaration)

// Step 2: Determine the heating mode logic
// Check if in heating mode
always @(*) begin
    // Step 2: Check if too_cold is 1 in heating mode
    if (mode == 1'b1 && too_cold == 1'b1) begin
        // Step 2: Set heater to 1 and aircon to 0 in heating mode
        heater = 1'b1;
        aircon = 1'b0;
        // Step 2: Set fan to 1 if heater is 1 or fan_on is 1
        fan = (heater == 1'b1 || fan_on == 1'b1) ? 1'b1 : 1'b0;
    end
    // Step 3: Determine the cooling mode logic
    // Check if in cooling mode
    else if (mode == 1'b0 && too_hot == 1'b1) begin
        // Step 3: Set aircon to 1 and heater to 0 in cooling mode
        aircon = 1'b1;
        heater = 1'b0;
        // Step 3: Set fan to 1 if aircon is 1 or fan_on is 1
        fan = (aircon == 1'b1 || fan_on == 1'b1) ? 1'b1 : 1'b0;
    end
    // Step 5: Implement the fan control logic
    // If neither heater nor air conditioner is on, set fan to 1 if fan_on is 1
    else begin
        // Step 5: Set fan to 1 if fan_on is 1, regardless of heating or cooling mode
        fan = fan_on;
        // Step 5: Set heater and aircon to 0 if neither is on
        heater = 1'b0;
        aircon = 1'b0;
    end
end

endmodule