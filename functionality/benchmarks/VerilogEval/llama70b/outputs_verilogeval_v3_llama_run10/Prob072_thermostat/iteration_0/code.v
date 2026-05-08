// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater,
    output reg aircon,
    output reg fan
);

// Step 2: Determine the mode of operation (heating or cooling)
// No explicit code needed for this step, it will be handled in the next steps

// Step 3: Control the heater in heating mode
// Step 4: Control the air conditioner in cooling mode
// Step 6: Ensure mutual exclusivity of heater and air conditioner
always @(*) begin
    // Step 3: Control the heater in heating mode
    if (mode == 1) begin // heating mode
        if (too_cold == 1) begin
            heater = 1; // turn on the heater
            aircon = 0; // ensure air conditioner is off
        end else begin
            heater = 0; // turn off the heater
        end
    end else begin // cooling mode
        heater = 0; // ensure heater is off
    end
    
    // Step 4: Control the air conditioner in cooling mode
    if (mode == 0) begin // cooling mode
        if (too_hot == 1) begin
            aircon = 1; // turn on the air conditioner
            heater = 0; // ensure heater is off
        end else begin
            aircon = 0; // turn off the air conditioner
        end
    end else begin // heating mode
        aircon = 0; // ensure air conditioner is off
    end
end

// Step 5: Control the fan
always @(*) begin
    // Step 5: Control the fan
    if ((heater == 1) || (aircon == 1) || (fan_on == 1)) begin
        fan = 1; // turn on the fan
    end else begin
        fan = 0; // turn off the fan
    end
end

// Step 7: Assign default values to output ports
// Not needed explicitly, as the always blocks will handle the assignments

endmodule