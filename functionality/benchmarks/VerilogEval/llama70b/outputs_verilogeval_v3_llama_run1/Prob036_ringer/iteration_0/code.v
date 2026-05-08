// Step 1: Declare the module and its ports
module TopModule(
    // Step 1a: Declare the input ports
    input ring, 
    input vibrate_mode, 
    // Step 1b: Declare the output ports
    output ringer, 
    output motor
);

// Step 2: Determine the ringer and motor control logic
// Step 2a: Check if the phone is in vibrate mode
// Step 2b: If in vibrate mode, turn on the motor and turn off the ringer
// Step 2c: If not in vibrate mode, check if the ring signal is high
// Step 2d: If the ring signal is high, turn on the ringer and turn off the motor
always @(ring, vibrate_mode) begin
    // Step 3: Implement the control logic using Verilog code
    // Step 3a: Use if-else statements to implement the control logic
    if (vibrate_mode) begin
        // If in vibrate mode, turn on the motor and turn off the ringer
        motor = 1'b1;
        ringer = 1'b0;
    end else if (ring) begin
        // If not in vibrate mode and the ring signal is high, turn on the ringer and turn off the motor
        ringer = 1'b1;
        motor = 1'b0;
    end else begin
        // If the ring signal is low, turn off both the ringer and motor
        ringer = 1'b0;
        motor = 1'b0;
    end
end

// Step 4: Combine the code into a single module
// The above code is already combined into a single module named TopModule

endmodule