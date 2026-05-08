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
            // Fix: Correct XOR flip-flop logic
            xor_ff <= x ^ xor_ff;

            // Fix: Correct AND flip-flop logic with complementary output
            and_ff <= x & ~and_ff;

            // Fix: Correct OR flip-flop logic with complementary output
            or_ff <= x | ~or_ff;
        end
    end

    // Fix: NOR Gate Logic to combine flip-flop outputs
    assign z = ~(xor_ff | and_ff | or_ff);

endmodule