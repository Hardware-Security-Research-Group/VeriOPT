module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Declare a 32-bit register to store the previous input value
reg [31:0] prev_in;

// Step 1: Update the previous input register and output register
// Update the previous input register and output register on the positive edge of the clock
always @(posedge clk) begin
    // Step 2: Reset the output register and previous input register if reset is asserted
    if (reset) begin
        out <= 32'd0; // Reset the output register to all zeros
        prev_in <= 32'd0; // Reset the previous input register to all zeros
    end else begin
        // Update the previous input register
        prev_in <= in; // Update the previous input register
    end
end

// Step 3: Compare the previous input signal with the current input signal
// Compare the previous input signal with the current input signal on the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Reset the output register if reset is asserted
    if (reset) begin
        out <= 32'd0; // Reset the output register to all zeros
    end else begin
        // Compare the previous input signal with the current input signal
        // If the current input signal is 0 and the previous input signal is 1, set the corresponding bit in the output register to 1
        for (int i = 0; i < 32; i++) begin
            if (in[i] == 0 && prev_in[i] == 1) begin
                // Fix 1: Set the corresponding bit in the output register to 1
                out[i] <= 1'b1; // Set the corresponding bit in the output register to 1
            end else if (in[i] == 1 && prev_in[i] == 0) begin
                // Fix 2: Reset the output register to all zeros
                out[i] <= 1'b0; // Reset the output register to all zeros
            end else begin
                // Fix 3: Retain the previous value of the output register
                out[i] <= out[i]; // Retain the previous value of the output register
            end
        end
    end
end

endmodule