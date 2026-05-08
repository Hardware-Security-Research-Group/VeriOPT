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
// The module interface has already been defined above

// Step 2: Determine the Thermostat Mode
// We will use the mode input to determine the thermostat mode
reg heating_mode;
always @(*) begin
    // Step 2: Determine the Thermostat Mode
    heating_mode = mode;
end

// Step 3: Implement Heating Mode Logic
// Step 4: Implement Cooling Mode Logic
// Step 5: Implement Fan Request Logic
// We will use a single always block to implement the logic
always @(*) begin
    // Step 3: Implement Heating Mode Logic
    if (heating_mode) begin
        // If it is too cold, turn on the heater and fan
        if (too_cold) begin
            heater = 1'b1;
            fan = 1'b1;
        end
        // If it is not too cold, turn off the heater and fan unless the fan is requested to be on
        else begin
            heater = 1'b0;
            if (fan_on) begin
                fan = 1'b1;
            end
            else begin
                fan = 1'b0;
            end
        end
        // Do not use the air conditioner in heating mode
        aircon = 1'b0;
    end
    // Step 4: Implement Cooling Mode Logic
    else begin
        // If it is too hot, turn on the air conditioner and fan
        if (too_hot) begin
            aircon = 1'b1;
            fan = 1'b1;
        end
        // If it is not too hot, turn off the air conditioner and fan unless the fan is requested to be on
        else begin
            aircon = 1'b0;
            if (fan_on) begin
                fan = 1'b1;
            end
            else begin
                fan = 1'b0;
            end
        end
        // Do not use the heater in cooling mode
        heater = 1'b0;
    end
end

// Step 6: Combine the Logic
// The logic has already been combined in the above always block

endmodule