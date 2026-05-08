module TopModule (
    input clk,
    input x,
    output z
);

    // Step 2: Declare Internal Wires and Registers
    reg xor_ff, and_ff, or_ff;

    // Step 6: D Flip-flops
    always @(posedge clk) begin
        // Flop to store the result of the XOR gate
        xor_ff <= x ^ xor_ff; // Step 3: XOR Gate

        // Flop to store the result of the AND gate
        and_ff <= x & ~and_ff; // Step 4: AND Gate

        // Flop to store the result of the OR gate
        or_ff <= x | ~or_ff; // Step 5: OR Gate
    end

    // Step 7: NOR Gate
    assign z = ~(xor_ff | and_ff | or_ff);

endmodule