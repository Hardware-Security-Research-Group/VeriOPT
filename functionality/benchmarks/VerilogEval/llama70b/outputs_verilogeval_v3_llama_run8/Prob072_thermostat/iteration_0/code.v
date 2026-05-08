module TopModule(
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater,
    output reg aircon,
    output reg fan
);

// Step 1: Define the Module Interface
// The module TopModule is defined with the specified input and output ports

// Step 2: Determine the Mode of Operation
// Implement a conditional statement to check the mode of operation (heating or cooling) based on the input mode
always @(*) begin
    // Step 3: Implement Heating Mode Logic
    // In heating mode (mode = 1), turn the heater on when it is too cold (too_cold = 1) and turn off the air conditioner
    if (mode == 1) begin
        // Turn the heater on when it is too cold
        if (too_cold == 1) begin
            heater = 1;
            // Turn on the fan when the heater is on
            if (heater == 1) begin
                fan = 1;
            end
        end else begin
            heater = 0;
        end
        // Turn off the air conditioner in heating mode
        aircon = 0;
    end
    // Step 4: Implement Cooling Mode Logic
    // In cooling mode (mode = 0), turn the air conditioner on when it is too hot (too_hot = 1) and turn off the heater
    else if (mode == 0) begin
        // Turn the air conditioner on when it is too hot
        if (too_hot == 1) begin
            aircon = 1;
            // Turn on the fan when the air conditioner is on
            if (aircon == 1) begin
                fan = 1;
            end
        end else begin
            aircon = 0;
        end
        // Turn off the heater in cooling mode
        heater = 0;
    end
    // Step 5: Implement Fan Control Logic
    // Turn on the fan when the user requests it (fan_on = 1), even if the heater and air conditioner are off
    if (fan_on == 1) begin
        fan = 1;
    end else if ((heater == 0) && (aircon == 0)) begin
        fan = 0;
    end
    // Step 6 and 7: Combine the Logic and Assign Output Signals
    // The output signals heater, aircon, and fan are assigned based on the combined logic
end

endmodule