module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Register to store previous state of the input vector
reg [31:0] prev_in;

// Sequential Logic for Capturing Transitions and Maintaining Output State
always @(posedge clk) begin
    if (reset) begin
        out <= 32'b0; // Reset Condition: Clear output on reset
        prev_in <= 32'b0; // Fix: Initialize prev_in during reset to a known state
    end else begin
        integer i;
        for (i = 0; i < 32; i = i + 1) begin
            // Transition Detection: Check for transition from 1 to 0
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                out[i] <= 1'b1; // Capture transition by setting output bit
            end
            // Maintain the output state unless reset
            else begin
                out[i] <= out[i]; // Maintain current state if no transition
            end
        end
        // Store Current State for Next Cycle
        prev_in <= in; 
    end
end

endmodule