module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

    // Internal register to hold the previous state of input
    reg [31:0] prev_in;

    // Sequential logic for detecting transitions and updating output
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Synchronously reset output and previous input state
            out <= 32'b0;
            prev_in <= 32'b0;
        end else begin
            // Iterate over each bit to detect transitions from 1 to 0
            integer i;
            for (i = 0; i < 32; i = i + 1) begin
                if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                    out[i] <= 1'b1;  // Set output bit on transition
                end
                // Maintain current state of output if no transition is detected
            end
            prev_in <= in;  // Update previous input state
        end
    end

endmodule