module TopModule (
    input clk,
    input x,
    input reset_n, // Added reset input for initialization
    output z
);

    // Declare Internal Registers for Flip-flop Outputs
    reg xor_ff, and_ff, or_ff;

    // D Flip-flops with Reset Logic
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            // Initialize all flip-flops to zero on reset
            xor_ff <= 0;
            and_ff <= 0;
            or_ff <= 0;
        end else begin
            // Correct XOR flip-flop logic
            xor_ff <= x ^ xor_ff;

            // Correct AND flip-flop logic using complementary output
            and_ff <= x & ~and_ff;

            // Correct OR flip-flop logic using complementary output
            or_ff <= x | ~or_ff;
        end
    end

    // Correct NOR Gate Logic to combine flip-flop outputs
    assign z = ~(xor_ff | and_ff | or_ff);

endmodule