module TopModule (
    input clk,
    input x,
    output z
);

    // Declare Internal Registers for Flip-flop Outputs
    reg xor_ff, and_ff, or_ff;

    // D Flip-flops with Reset Logic
    always @(posedge clk) begin
        // Fix: Ensure XOR flip-flop is updated with XOR gate logic
        xor_ff <= x ^ xor_ff;

        // Fix: Ensure AND flip-flop is updated with AND gate logic
        and_ff <= x & ~and_ff;

        // Fix: Ensure OR flip-flop is updated with OR gate logic
        or_ff <= x | ~or_ff;
    end

    // Fix: Implement NOR Gate Logic to combine flip-flop outputs
    assign z = ~(xor_ff | and_ff | or_ff);

endmodule