module TopModule (
    input wire ring,          // Step 2: Declare input port 'ring'
    input wire vibrate_mode,  // Step 2: Declare input port 'vibrate_mode'
    output reg ringer,        // Step 2: Declare output port 'ringer'
    output reg motor          // Step 2: Declare output port 'motor'
);

// Step 3: Implement the logic to control the outputs based on the input conditions
always @(*) begin
    if (ring) begin
        // If 'ring' is active, check the 'vibrate_mode'
        if (vibrate_mode) begin
            // If 'vibrate_mode' is 1, activate the motor and deactivate the ringer
            motor = 1;
            ringer = 0;
        end else begin
            // If 'vibrate_mode' is 0, activate the ringer and deactivate the motor
            ringer = 1;
            motor = 0;
        end
    end else begin
        // If 'ring' is not active, both 'ringer' and 'motor' should be off
        ringer = 0;
        motor = 0;
    end
end

endmodule