module TopModule (
    input ring,          // Input for incoming call indication
    input vibrate_mode,  // Input to indicate if the phone is in vibrate mode
    output reg ringer,   // Output to control the phone's ringer
    output reg motor     // Output to control the phone's vibration motor
);

// Step 2: Combinational Logic
// Implement the logic to control the ringer and motor outputs based on the ring and vibrate_mode inputs.
always @(*) begin
    // Check if there is an incoming call
    if (ring) begin
        // If vibrate_mode is active, turn on the motor and turn off the ringer
        if (vibrate_mode) begin
            motor = 1;
            ringer = 0;
        end else begin
            // If vibrate_mode is not active, turn on the ringer and turn off the motor
            ringer = 1;
            motor = 0;
        end
    end else begin
        // If there is no incoming call, turn off both ringer and motor
        ringer = 0;
        motor = 0;
    end
end

endmodule