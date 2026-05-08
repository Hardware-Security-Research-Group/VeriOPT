module TopModule (
    input wire ring,           // Input: signal indicating an incoming call
    input wire vibrate_mode,   // Input: signal indicating if the phone is in vibrate mode
    output wire ringer,        // Output: signal to control the phone ringer
    output wire motor          // Output: signal to control the phone vibration motor
);

// Step 4a: Implement logic for ringer output
// Ringer is active (1) when there is a ring signal and vibrate_mode is not active (vibrate_mode = 0).
assign ringer = ring & ~vibrate_mode;

// Step 4b: Implement logic for motor output
// Motor is active (1) when there is a ring signal and vibrate_mode is active (vibrate_mode = 1).
assign motor = ring & vibrate_mode;

// Step 5a: Ensure mutual exclusivity
// The logic ensures that ringer and motor are never both active at the same time
// because they depend on the mutually exclusive values of vibrate_mode.

endmodule