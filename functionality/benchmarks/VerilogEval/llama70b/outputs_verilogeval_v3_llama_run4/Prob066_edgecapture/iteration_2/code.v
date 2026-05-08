module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration)

// Step 2: Initialize the output register
reg [31:0] prev_in; // register to store the previous input value

// Step 3: Compare each bit of the input vector with its previous value
always @(posedge clk) begin
    // Step 4: Handle the reset condition
    if (reset) begin
        // Initialize the output register to zero on reset
        // Fix: Also reset the prev_in register to zero when reset is high
        out <= 32'd0;
        prev_in <= 32'd0; // Reset prev_in to zero when reset is high
    end else begin
        // Step 5: Update the output register based on the comparison
        prev_in <= in;
        for (int i = 0; i < 32; i++) begin
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                // If a transition from 1 to 0 is detected, set the corresponding bit in the output register to 1
                out[i] <= 1'b1;
            end else begin
                // Preserve the previous value of the out register when no transition is detected
                // Fix: Added this else clause to preserve the previous value of the out register
                out[i] <= out[i];
            end
        end
    end
end

// Step 6: Assign the output register to the output port
// (already done in the always block)

endmodule