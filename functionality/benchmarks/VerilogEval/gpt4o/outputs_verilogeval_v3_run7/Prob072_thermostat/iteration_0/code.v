module TopModule (
    input mode,       // Input to select between heating mode (1) and cooling mode (0)
    input too_cold,   // Input signal indicating if it's too cold
    input too_hot,    // Input signal indicating if it's too hot
    input fan_on,     // Input signal from user to manually turn on the fan
    output heater,    // Output signal to control the heater
    output aircon,    // Output signal to control the air conditioner
    output fan        // Output signal to control the fan
);

// Step 3: Heater Control Logic (Heating Mode)
// Turn the heater on when in heating mode (mode = 1) and when it's too cold (too_cold = 1).
assign heater = mode & too_cold;

// Step 4: Air Conditioner Control Logic (Cooling Mode)
// Turn the air conditioner on when in cooling mode (mode = 0) and when it's too hot (too_hot = 1).
assign aircon = ~mode & too_hot;

// Step 5: Fan Control Logic
// Turn the fan on if either the heater or air conditioner is on, or if the user requests the fan to be on (fan_on = 1).
assign fan = heater | aircon | fan_on;

endmodule