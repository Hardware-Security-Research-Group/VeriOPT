module TopModule (
    input wire ring,         // Input signal for incoming call
    input wire vibrate_mode, // Input signal for vibrate mode
    output reg ringer,       // Output signal to control ringer
    output reg motor         // Output signal to control motor
);

always @(*) begin
    // Step 1: Check if the 'ring' input is active
    if (ring) begin
        // Step 2: If 'vibrate_mode' is active, set 'motor' to 1 and 'ringer' to 0
        if (vibrate_mode) begin
            motor = 1;
            ringer = 0;
        end else begin
            // Step 3: If 'vibrate_mode' is not active, set 'ringer' to 1 and 'motor' to 0
            motor = 0;
            ringer = 1;
        end
    end else begin
        // Step 4: If 'ring' is not active, both 'ringer' and 'motor' should be set to 0
        motor = 0;
        ringer = 0;
    end
end

endmodule