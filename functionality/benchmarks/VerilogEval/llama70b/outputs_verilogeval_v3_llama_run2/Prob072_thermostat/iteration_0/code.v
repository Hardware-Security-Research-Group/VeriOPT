module TopModule (
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater,
    output reg aircon,
    output reg fan
);

// Step 1: Declare the module TopModule with the specified interface
// (Already done in the module declaration above)

// Step 2: Determine the mode of operation (heating or cooling)
// Use a conditional statement to check the value of the mode input
always @(*) begin
    // If mode is 1, the thermostat is in heating mode
    if (mode == 1) begin
        // Step 3: Control the heater and air conditioner based on the mode and temperature
        // In heating mode (mode = 1):
        // If too_cold is 1, turn the heater on
        if (too_cold == 1) begin
            heater = 1'b1; // Turn the heater on
        end else begin
            heater = 1'b0; // Turn the heater off
        end
        // The air conditioner should be off
        aircon = 1'b0;
    end 
    // If mode is 0, the thermostat is in cooling mode
    else if (mode == 0) begin
        // Step 3: Control the heater and air conditioner based on the mode and temperature
        // In cooling mode (mode = 0):
        // If too_hot is 1, turn the air conditioner on
        if (too_hot == 1) begin
            aircon = 1'b1; // Turn the air conditioner on
        end else begin
            aircon = 1'b0; // Turn the air conditioner off
        end
        // The heater should be off
        heater = 1'b0;
    end 
    // Step 4: Control the fan based on the heater, air conditioner, and fan_on input
    // If the heater or air conditioner is on, turn the fan on
    if (heater == 1 || aircon == 1) begin
        fan = 1'b1; // Turn the fan on
    end 
    // If fan_on is 1, turn the fan on, regardless of the heater and air conditioner status
    else if (fan_on == 1) begin
        fan = 1'b1; // Turn the fan on
    end 
    // If neither the heater, air conditioner, nor fan_on is on, turn the fan off
    else begin
        fan = 1'b0; // Turn the fan off
    end
    // Step 5: Assign the output values to the heater, aircon, and fan ports
    // (Already done in the previous steps)
end

endmodule