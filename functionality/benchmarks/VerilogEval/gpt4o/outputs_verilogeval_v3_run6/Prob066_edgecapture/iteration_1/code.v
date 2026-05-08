module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

    // Step 2: Declare Internal Registers
    reg [31:0] prev_in;  // Register to hold previous state of input
    reg [31:0] out_reg;  // Register to hold output

    // Step 3: Implement the Sequential Logic
    always @(posedge clk) begin
        // Fix: Synchronous Reset Logic
        if (reset) begin
            out_reg <= 32'b0;  // Reset the output vector synchronously
        end else begin
            // Fix: Transition Detection Logic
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

    // Step 4: Assign Output
    assign out = out_reg;

endmodule