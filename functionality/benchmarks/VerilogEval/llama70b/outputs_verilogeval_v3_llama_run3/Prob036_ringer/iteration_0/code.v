module TopModule(
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 1: Declare the module and its ports (already done above)

// Step 2: Determine the control logic for the ringer and motor
// If vibrate_mode is 1, set motor to 1 and ringer to 0 when ring is 1
// If vibrate_mode is 0, set ringer to 1 and motor to 0 when ring is 1
// If ring is 0, set both ringer and motor to 0

// Step 3: Implement the logic using Verilog code
// Use conditional statements (e.g., if statements) to implement the control logic
always @(*) begin
    // Step 2 and 3: Implement the control logic
    if (ring == 1'b1) begin
        // If vibrate_mode is 1, set motor to 1 and ringer to 0
        if (vibrate_mode == 1'b1) begin
            motor = 1'b1;
            ringer = 1'b0;
        end
        // If vibrate_mode is 0, set ringer to 1 and motor to 0
        else begin
            motor = 1'b0;
            ringer = 1'b1;
        end
    end
    // If ring is 0, set both ringer and motor to 0
    else begin
        motor = 1'b0;
        ringer = 1'b0;
    end
end

// Step 4: Ensure the module is combinational (already ensured by using always @(*) block)

endmodule