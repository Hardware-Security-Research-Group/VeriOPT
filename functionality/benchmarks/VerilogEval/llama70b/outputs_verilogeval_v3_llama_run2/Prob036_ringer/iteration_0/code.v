module TopModule(
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Determine the output based on the input conditions
// We will use a simple if-else statement to implement the logic
always @(*) begin
    // Step 3: Implement the logic using combinational logic
    if (ring) begin
        // If the phone needs to ring
        if (vibrate_mode) begin
            // Step 2 and 3: If in vibrate mode and needs to ring, set motor to 1 and ringer to 0
            motor = 1'b1;
            ringer = 1'b0;
        end else begin
            // Step 2 and 3: If not in vibrate mode and needs to ring, set ringer to 1 and motor to 0
            motor = 1'b0;
            ringer = 1'b1;
        end
    end else begin
        // Step 2 and 3: If does not need to ring, set both ringer and motor to 0
        motor = 1'b0;
        ringer = 1'b0;
    end
    // Step 4: Assign the output values
    // (Already done in the if-else statements above)
end

endmodule