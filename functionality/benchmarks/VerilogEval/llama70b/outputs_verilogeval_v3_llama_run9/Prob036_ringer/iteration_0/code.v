module TopModule(
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 1: Declare the module and ports
// (Already declared above)

// Step 2: Determine the condition for vibrate mode
// Check if the phone is in vibrate mode (vibrate_mode = 1)
always @(*) begin
    // Step 3: Determine the condition for ringing
    // If the phone needs to ring (ring = 1) and it's in vibrate mode, set the motor output to 1
    if (vibrate_mode && ring) begin
        // Set the motor output to 1
        motor = 1'b1;
        // Set the ringer output to 0 to ensure both are not 1 at the same time
        ringer = 1'b0;
    end
    // If the phone needs to ring (ring = 1) and it's not in vibrate mode, set the ringer output to 1
    else if (ring && !vibrate_mode) begin
        // Set the ringer output to 1
        ringer = 1'b1;
        // Set the motor output to 0 to ensure both are not 1 at the same time
        motor = 1'b0;
    end
    // If the phone does not need to ring (ring = 0), set both outputs to 0
    else begin
        // Set the motor output to 0
        motor = 1'b0;
        // Set the ringer output to 0
        ringer = 1'b0;
    end
end

// Step 4: Implement the logic
// (Already implemented above in the always block)

// Step 5: Write the Verilog code
// (Already written above)

endmodule