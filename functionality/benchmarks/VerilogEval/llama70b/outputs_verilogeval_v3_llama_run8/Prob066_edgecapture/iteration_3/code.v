// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Step 2: Define the internal signals and registers
reg [31:0] prev_in; // to store the previous value of the input signal
reg [31:0] out_reg; // to store the output value

// Step 3: Implement the logic to capture the input signal transition
always @ (posedge clk) begin
    // Step 4: Implement the reset logic
    if (reset) begin // Fix: Added reset condition to reset the output register
        out_reg <= 32'd0; // Reset the output register when reset is high
    end else begin
        // Fix: Modified the logic to capture all possible transitions in the input signal
        for (int i = 0; i < 32; i++) begin
            if (prev_in[i] && ~in[i]) begin // Check for transition from 1 to 0
                out_reg[i] <= 1'b1; // Set the output bit to 1 when transition from 1 to 0 is detected
            end else begin
                // Fix: Keep the output bit unchanged when no transition is detected
                out_reg[i] <= out_reg[i]; // Keep the output bit unchanged
            end
        end
        // Fix: Added a line to update the previous input value
        prev_in <= in; // Update the previous input value
    end
end

// Step 5: Implement the output logic
assign out = out_reg; // Assign the output value to the out port

// Initial block to initialize prev_in and out_reg
initial begin
    prev_in = 32'd0; // Initialize prev_in to 0
    out_reg = 32'd0; // Initialize out_reg to 0
end

endmodule