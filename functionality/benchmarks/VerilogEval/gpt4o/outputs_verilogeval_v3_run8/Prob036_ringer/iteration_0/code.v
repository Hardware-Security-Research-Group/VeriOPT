module TopModule(
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 2: Logic to Control Ringer and Motor
always @(*) begin
    if (ring) begin
        // Step 2b: If ring is active
        if (vibrate_mode) begin
            // Step 2b.ii: Vibrate mode is active, turn on motor
            motor = 1;
            ringer = 0;
        end else begin
            // Step 2b.iii: Vibrate mode is inactive, turn on ringer
            ringer = 1;
            motor = 0;
        end
    end else begin
        // Step 2c: If ring is inactive, turn off both ringer and motor
        ringer = 0;
        motor = 0;
    end
end

endmodule