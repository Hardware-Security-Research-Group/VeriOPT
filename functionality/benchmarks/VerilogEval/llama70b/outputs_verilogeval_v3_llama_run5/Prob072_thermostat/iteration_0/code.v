module TopModule(
    input  mode, 
    input  too_cold, 
    input  too_hot, 
    input  fan_on, 
    output reg heater, 
    output reg aircon, 
    output reg fan
);

// Step 1: Define the Module Interface
// Module name is TopModule with specified input and output ports

// Step 2: Determine the Thermostat Mode
// Use a conditional statement to determine the current mode of the thermostat
// based on the mode input
reg heating_mode;
always @(mode) begin
    // If mode is 1, the thermostat is in heating mode
    // If mode is 0, the thermostat is in cooling mode
    heating_mode = mode;
end

// Step 3: Control the Heater
// In heating mode, check the too_cold input to determine if the heater should be turned on
always @(heating_mode or too_cold) begin
    // If heating mode is 1 and too_cold is 1, turn on the heater
    // If heating mode is 1 and too_cold is 0, turn off the heater
    // If heating mode is 0, the heater should always be off
    if (heating_mode && too_cold) begin
        heater = 1'b1;
    end else if (heating_mode && !too_cold) begin
        heater = 1'b0;
    end else begin
        heater = 1'b0;
    end
end

// Step 4: Control the Air Conditioner
// In cooling mode, check the too_hot input to determine if the air conditioner should be turned on
always @(heating_mode or too_hot) begin
    // If cooling mode is 1 and too_hot is 1, turn on the air conditioner
    // If cooling mode is 1 and too_hot is 0, turn off the air conditioner
    // If cooling mode is 0, the air conditioner should always be off
    if (!heating_mode && too_hot) begin
        aircon = 1'b1;
    end else if (!heating_mode && !too_hot) begin
        aircon = 1'b0;
    end else begin
        aircon = 1'b0;
    end
end

// Step 5: Control the Fan
// If the heater or air conditioner is on, turn on the fan
// If the user requests the fan to be turned on, turn on the fan
always @(heater or aircon or fan_on) begin
    // If heater or aircon is on, or fan_on is 1, turn on the fan
    if (heater || aircon || fan_on) begin
        fan = 1'b1;
    end else begin
        fan = 1'b0;
    end
end

// Step 6: Combine the Control Logic
// No additional logic needed, control signals are already combined in previous steps

endmodule