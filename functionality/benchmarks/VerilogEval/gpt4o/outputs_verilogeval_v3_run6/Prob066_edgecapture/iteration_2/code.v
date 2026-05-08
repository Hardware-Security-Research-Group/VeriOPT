module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

    // Declare Internal Registers
    reg [31:0] prev_in;  // Register to hold previous state of input
    reg [31:0] out_reg;  // Register to hold output

    // Implement the Sequential Logic
    always @(posedge clk) begin
        // Fix: Ensure Synchronous Reset Logic
        if (reset) begin
            out_reg <= 32'b0;  // Reset the output vector synchronously
            prev_in <= 32'b0;  // Fix: Reset prev_in to ensure clean state
        end else begin
            // Transition Detection Logic
            integer i;  // Loop variable for iterating over bits
            for (i = 0; i < 32; i = i + 1) begin
                // Detect transition from 1 to 0 and capture the transition
                if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                    out_reg[i] <= 1'b1;  // Capture transition by setting output bit
                end
                // Maintain current output value if no transition is detected
                else begin
                    out_reg[i] <= out_reg[i];
                end
            end
            prev_in <= in;  // Update prev_in with the current input
        end
    end

    // Assign Output
    assign out = out_reg;

endmodule