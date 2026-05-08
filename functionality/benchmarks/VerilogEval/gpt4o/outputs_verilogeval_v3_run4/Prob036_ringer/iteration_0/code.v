module TopModule (
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 3: Logic Implementation
always @(*) begin
    // Step 5: Default State
    ringer = 0;
    motor = 0;

    // Step 4: Conditional Logic
    if (ring) begin
        if (vibrate_mode) begin
            // vibrate_mode = 1: Activate motor, deactivate ringer
            motor = 1;
            ringer = 0;
        end else begin
            // vibrate_mode = 0: Activate ringer, deactivate motor
            ringer = 1;
            motor = 0;
        end
    end
end

endmodule