module TopModule (
    input wire ring,         // Input signal indicating an incoming call
    input wire vibrate_mode, // Input signal indicating if the phone is in vibrate mode
    output wire ringer,      // Output to control the ringer
    output wire motor        // Output to control the vibration motor
);

// Step 2: Implement the Logic for Controlling Outputs
// If ring is high, determine which output to activate based on vibrate_mode
assign ringer = ring & ~vibrate_mode; // Turn on ringer if ring is high and vibrate_mode is low
assign motor = ring & vibrate_mode;   // Turn on motor if ring is high and vibrate_mode is high

// Step 3: No additional logic is needed as outputs are controlled directly
// using continuous assignment.

endmodule