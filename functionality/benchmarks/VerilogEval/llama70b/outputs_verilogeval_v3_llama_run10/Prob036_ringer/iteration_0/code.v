module TopModule(
    input ring,
    input vibrate_mode,
    output reg ringer,
    output reg motor
);

// Step 1: Module Declaration
// The module TopModule has been declared with the specified input and output ports.
// This module implements a circuit to control a cellphone's ringer and vibration motor.

// Step 2: Input Signal Processing
// Step 2: Input Signal Processing - Using vibrate_mode to determine ringer or motor output.
// We will use the vibrate_mode input to determine whether to turn on the ringer or the motor.
reg vibrate_mode_reg;
always @(*) begin
    vibrate_mode_reg = vibrate_mode;
end

// Step 3: Ringer and Motor Control
// We will use conditional statements to control the ringer and motor outputs based on the ring and vibrate_mode inputs.
always @(*) begin
    // If the phone needs to ring and the phone is in vibrate mode, turn on the motor and keep the ringer off.
    if (ring && vibrate_mode_reg) begin
        // Step 3a: Turn on the motor and keep the ringer off when the phone needs to ring and is in vibrate mode.
        motor = 1'b1; // Turn on the motor
        ringer = 1'b0; // Keep the ringer off
    end
    // If the phone needs to ring and the phone is not in vibrate mode, turn on the ringer and keep the motor off.
    else if (ring && !vibrate_mode_reg) begin
        // Step 3b: Turn on the ringer and keep the motor off when the phone needs to ring and is not in vibrate mode.
        ringer = 1'b1; // Turn on the ringer
        motor = 1'b0; // Keep the motor off
    end
    // If the phone does not need to ring, turn off both the ringer and the motor.
    else begin
        // Step 3c: Turn off both the ringer and the motor when the phone does not need to ring.
        ringer = 1'b0; // Turn off the ringer
        motor = 1'b0; // Turn off the motor
    end
end

// Step 4: Output Assignment
// Step 4: Output Assignment - Assigning the final values to the ringer and motor outputs.
// The values of ringer and motor have been assigned based on the conditions specified in the previous step.
// No additional code is required for this step, as the values are already assigned in the previous always block.

endmodule