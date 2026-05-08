module TopModule (
    input  clk,
    input  reset,
    input  [31:0] in,
    output [31:0] out
);

// Step 1: Declare the module and its ports
// (Already done above)

// Step 2: Initialize the output register
reg [31:0] out_reg; // Output register to store the output value
reg [31:0] prev_in; // Register to store the previous value of the input signal

// Step 3: Detect the falling edge of the input signal
always @(posedge clk) begin
    // Step 3: Detect the falling edge of the input signal
    if (~reset) begin // If reset is active
        // Step 4: Update the output register
        out_reg <= 32'd0; // Reset out_reg to 0
        prev_in <= 32'd0; // Reset prev_in to 0
    end else begin
        // Step 3: Detect the falling edge of the input signal
        prev_in <= in; // Update prev_in with the current value of in
        for (int i = 0; i < 32; i++) begin
            if (~in[i] && prev_in[i]) begin // If a falling edge is detected
                // Step 4: Update the output register
                out_reg[i] <= 1'b1; // Set the corresponding bit in out_reg to 1
            end
        end
    end
end

// Step 5: Assign the output
assign out = out_reg; // Assign the value of out_reg to the output port out

endmodule