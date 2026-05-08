module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Step 1: Declare the module TopModule with the given interface
// The module name is TopModule, and the input and output ports are declared as specified

// Step 2: Initialize the output register
// Declare a 32-bit register to store the output values
reg [31:0] prev_in; // Register to store the previous input value

// Step 3: Detect the change in input signal from 1 to 0
// Use a 32-bit register to store the previous value of the input signal
always @(*) begin
    // Compare the current input signal with the previous input signal
    // If the current input signal is 0 and the previous input signal is 1, set the corresponding bit in the output register to 1
    for (int i = 0; i < 32; i++) begin
        if (in[i] == 0 && prev_in[i] == 1) begin
            out[i] = 1'b1; // Set the corresponding bit in the output register to 1
        end
    end
end

// Step 4: Update the output register
// Update the output register on the positive edge of the clock
always @(posedge clk) begin
    // If the reset signal is high, reset the output register to all zeros
    if (reset) begin
        out <= 32'd0; // Reset the output register to all zeros
    end else begin
        // Update the previous input register
        prev_in <= in; // Update the previous input register
    end
end

endmodule