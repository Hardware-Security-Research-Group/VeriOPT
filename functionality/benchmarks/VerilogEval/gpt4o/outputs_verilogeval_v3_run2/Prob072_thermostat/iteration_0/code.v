module TopModule(
    input mode,      // Input: Mode of operation (1 for heating, 0 for cooling)
    input too_cold,  // Input: Signal indicating it is too cold
    input too_hot,   // Input: Signal indicating it is too hot
    input fan_on,    // Input: User request to turn on the fan
    output heater,   // Output: Control signal for the heater
    output aircon,   // Output: Control signal for the air conditioner
    output fan       // Output: Control signal for the fan
);

    // Step 3: Combinational Logic

    // Logic for heater:
    // Turn on the heater in heating mode if it is too cold
    assign heater = mode && too_cold;

    // Logic for aircon:
    // Turn on the air conditioner in cooling mode if it is too hot
    assign aircon = ~mode && too_hot;

    // Logic for fan:
    // Turn on the fan if either the heater or air conditioner is on, or if the user requested the fan to be on
    assign fan = heater || aircon || fan_on;

endmodule