module TopModule(
    input clk,
    input rst_n, // Reset input
    input in,
    output reg out
);

// Initialize the output out to 0
initial out = 1'b0;

reg prev_out; // Variable to store the previous value of out

// Fix: Use a variable to store the previous value of out
// Fix: Update the prev_out signal with the current value of out
// Fix: Update the out signal with the XOR gate output using the prev_out signal
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset out and prev_out to 0 when reset is active
        out <= 1'b0;
        prev_out <= 1'b0;
    end else begin
        // Update the prev_out signal with the current value of out
        prev_out <= out;
        // Update the out signal with the XOR gate output
        out <= in ^ prev_out; // Implementation of the XOR gate
    end
end

endmodule