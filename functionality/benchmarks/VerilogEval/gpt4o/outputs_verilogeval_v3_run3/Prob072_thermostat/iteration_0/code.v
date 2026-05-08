module TopModule (
    input mode,
    input too_cold,
    input too_hot,
    input fan_on,
    output reg heater,
    output reg aircon,
    output reg fan
);

    // Step 2: Internal Logic for Heating Mode
    always @(*) begin
        // Initialize outputs to default values
        heater = 0;
        aircon = 0;
        fan = 0;

        // Check the mode
        if (mode == 1) begin
            // Heating mode
            // Step 2.2: If too_cold is 1, turn on the heater
            if (too_cold == 1) begin
                heater = 1;
            end
            // Step 2.3: Ensure aircon is off in heating mode
            aircon = 0;
        end else begin
            // Cooling mode
            // Step 3.2: If too_hot is 1, turn on the aircon
            if (too_hot == 1) begin
                aircon = 1;
            end
            // Step 3.3: Ensure heater is off in cooling mode
            heater = 0;
        end

        // Step 4: Fan Control Logic
        // Step 5.1: The fan output should be on if any condition is met
        if (fan_on == 1 || heater == 1 || aircon == 1) begin
            fan = 1;
        end
    end
endmodule