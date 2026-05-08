// Step 1: Module Declaration
module TopModule (
    input ring,          // Step 2: Input port declaration for incoming call
    input vibrate_mode,  // Step 2: Input port declaration for vibration mode
    output reg ringer,   // Step 2: Output port declaration for ringer
    output reg motor     // Step 2: Output port declaration for motor
);

    // Step 3: Logic Implementation
    always @(*) begin
        if (vibrate_mode) begin
            // Step 3: If vibrate_mode is active, turn on the motor
            motor = 1;
            ringer = 0;  // Ensure ringer is off
        end else begin
            // Step 3: If vibrate_mode is not active, turn on the ringer
            ringer = 1;
            motor = 0;  // Ensure motor is off
        end
    end

    // Step 4: Completeness Check
    // The logic ensures that only one of the outputs (ringer or motor) is active
    // based on the vibrate_mode input.

endmodule