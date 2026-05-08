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

// Step 2: Determine the operating mode
// No explicit code needed for this step

// Step 3: Control the heater
// Step 4: Control the air conditioner
// Step 5: Control the fan
// Step 6: Implement the logic
// Step 7: Assign output values
always @(*) begin
    // Step 3: Control the heater
    if (mode == 1) begin // Heating mode
        if (too_cold == 1) begin
            heater = 1; // Turn on heater if too cold
        end else begin
            heater = 0; // Turn off heater if not too cold
        end
    end else begin // Cooling mode
        heater = 0; // Always turn off heater in cooling mode
    end

    // Step 4: Control the air conditioner
    if (mode == 0) begin // Cooling mode
        if (too_hot == 1) begin
            aircon = 1; // Turn on air conditioner if too hot
        end else begin
            aircon = 0; // Turn off air conditioner if not too hot
        end
    end else begin // Heating mode
        aircon = 0; // Always turn off air conditioner in heating mode
    end

    // Step 5: Control the fan
    if (heater == 1 || aircon == 1) begin
        fan = 1; // Turn on fan if heater or air conditioner is on
    end else if (fan_on == 1) begin
        fan = 1; // Turn on fan if fan_on signal is high
    end else begin
        fan = 0; // Turn off fan otherwise
    end
end

endmodule