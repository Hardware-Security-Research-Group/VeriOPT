module TopModule (
    input ring,          // Input signal indicating an incoming call
    input vibrate_mode,  // Input signal indicating if vibrate mode is active
    output reg ringer,   // Output signal to control the ringer
    output reg motor     // Output signal to control the motor
);

// Step 3: Logic Implementation
always @(*) begin
    if (ring) begin
        // Step 3.1 & 3.2: Check if the phone is in vibrate mode
        if (vibrate_mode) begin
            // Vibrate mode is active, turn on the motor, turn off the ringer
            motor = 1;
            ringer = 0;
        end else begin
            // Vibrate mode is not active, turn on the ringer, turn off the motor
            ringer = 1;
            motor = 0;
        end
    end else begin
        // Step 3.3: If ring is low, both ringer and motor should be off
        ringer = 0;
        motor = 0;
    end
end

endmodule