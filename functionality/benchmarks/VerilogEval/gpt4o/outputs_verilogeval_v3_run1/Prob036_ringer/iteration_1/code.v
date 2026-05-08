module TopModule (
    input ring,          // Input port for incoming call
    input vibrate_mode,  // Input port for vibration mode
    output reg ringer,   // Output port for ringer
    output reg motor     // Output port for motor
);

    // Logic Implementation
    always @(*) begin
        if (ring) begin  // Fix: Ensure outputs are only set when there is an incoming call
            if (vibrate_mode) begin
                // If vibrate_mode is active, turn on the motor
                motor = 1;
                ringer = 0;  // Ensure ringer is off
            end else begin
                // If vibrate_mode is not active, turn on the ringer
                ringer = 1;
                motor = 0;  // Ensure motor is off
            end
        end else begin
            // Fix: If there is no ring, both outputs should be off
            ringer = 0;
            motor = 0;
        end
    end

    // Completeness Check
    // The logic ensures that only one of the outputs (ringer or motor) is active
    // based on the vibrate_mode input and the presence of an incoming ring.

endmodule