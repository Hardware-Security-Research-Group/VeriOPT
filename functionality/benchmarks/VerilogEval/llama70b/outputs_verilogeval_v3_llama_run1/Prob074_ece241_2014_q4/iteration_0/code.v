// Step 1: Define the Module Interface
module TopModule(
    input  clk,
    input  x,
    output z
);

// Step 2: Define the Internal Signals and Registers
reg xor_out, and_out, or_out; // Outputs of the gates
reg xor_ff, and_ff, or_ff; // Outputs of the D flip-flops
reg xor_ff_prev, and_ff_prev, or_ff_prev; // Previous outputs of the D flip-flops

// Step 3: Implement the XOR Gate and D Flip-Flop
// Implement the XOR gate with x as one input and the output of the corresponding D flip-flop as the other input
assign xor_out = x ^ xor_ff;
// Connect the output of the XOR gate to the input of the corresponding D flip-flop
always @(posedge clk) begin
    // Step 7: Initialize the D flip-flops
    if (!xor_ff_prev) begin
        xor_ff <= 1'b0;
    end else begin
        xor_ff <= xor_out;
    end
    xor_ff_prev <= xor_ff;
end

// Step 4: Implement the AND Gate and D Flip-Flop
// Implement the AND gate with x as one input and the complemented output of the corresponding D flip-flop as the other input
assign and_out = x & ~and_ff;
// Connect the output of the AND gate to the input of the corresponding D flip-flop
always @(posedge clk) begin
    // Step 7: Initialize the D flip-flops
    if (!and_ff_prev) begin
        and_ff <= 1'b0;
    end else begin
        and_ff <= and_out;
    end
    and_ff_prev <= and_ff;
end

// Step 5: Implement the OR Gate and D Flip-Flop
// Implement the OR gate with x as one input and the complemented output of the corresponding D flip-flop as the other input
assign or_out = x | ~or_ff;
// Connect the output of the OR gate to the input of the corresponding D flip-flop
always @(posedge clk) begin
    // Step 7: Initialize the D flip-flops
    if (!or_ff_prev) begin
        or_ff <= 1'b0;
    end else begin
        or_ff <= or_out;
    end
    or_ff_prev <= or_ff;
end

// Step 6: Implement the NOR Gate
// Implement the NOR gate with the outputs of the three D flip-flops as inputs
assign z = ~(xor_ff | and_ff | or_ff);

endmodule