// TopModule for thermostat controller
module TopModule(
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater, // Changed from output to output reg
    output reg aircon, // Changed from output to output reg
    output reg fan // Changed from output to output reg
);

// Step 1: Define the Module Interface
// Module name: TopModule
// Input ports: mode, too_cold, too_hot, fan_on
// Output ports: heater, aircon, fan

// Step 2: Determine the Thermostat Mode
// Use a conditional statement to determine the current mode of the thermostat (heating or cooling) based on the mode input
reg current_mode;
always @(mode) begin
    // Assign a variable to store the current mode
    current_mode = mode;
end

// Step 3: Control the Heater
// In heating mode (current_mode == 1), check if it's too cold (too_cold == 1)
// If it's too cold, turn on the heater (heater = 1)
// Otherwise, turn off the heater (heater = 0)
always @(current_mode or too_cold) begin
    if (current_mode == 1'b1 && too_cold == 1'b1) begin
        // Turn on the heater
        heater = 1'b1;
    end else begin
        // Turn off the heater
        heater = 1'b0;
    end
end

// Step 4: Control the Air Conditioner
// In cooling mode (current_mode == 0), check if it's too hot (too_hot == 1)
// If it's too hot, turn on the air conditioner (aircon = 1)
// Otherwise, turn off the air conditioner (aircon = 0)
always @(current_mode or too_hot) begin
    if (current_mode == 1'b0 && too_hot == 1'b1) begin
        // Turn on the air conditioner
        aircon = 1'b1;
    end else begin
        // Turn off the air conditioner
        aircon = 1'b0;
    end
end

// Step 5: Control the Fan
// If the heater or air conditioner is on, turn on the fan (fan = 1)
// If the user requests the fan to turn on (fan_on == 1), turn on the fan (fan = 1)
// Otherwise, turn off the fan (fan = 0)
always @(heater or aircon or fan_on) begin
    if (heater == 1'b1 || aircon == 1'b1 || fan_on == 1'b1) begin
        // Turn on the fan
        fan = 1'b1;
    end else begin
        // Turn off the fan
        fan = 1'b0;
    end
end

// Step 6: Combine the Logic
// No additional logic is required as the above steps already implement the required functionality

// FIX: Changed output ports to output reg to allow assignment
// FIX: No other changes were required to fix the errors

endmodule