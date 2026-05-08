module TopModule (
    input clk,
    input x,
    output z
);

// Internal registers for D flip-flops
reg xor_ff, and_ff, or_ff;

// Initial Reset: set all D flip-flops to zero
initial begin
    xor_ff = 0;
    and_ff = 0;
    or_ff = 0;
end

// Registers to store the outputs of gates
reg xor_out, and_out, or_out;

// XOR Gate and D Flip-Flop
always @(posedge clk) begin
    // XOR gate: x XOR xor_ff
    xor_out <= x ^ xor_ff;
    // D Flip-Flop for XOR output
    xor_ff <= xor_out;
end

// AND Gate and D Flip-Flop
always @(posedge clk) begin
    // AND gate: x AND ~and_ff
    and_out <= x & ~and_ff;
    // D Flip-Flop for AND output
    and_ff <= and_out;
end

// OR Gate and D Flip-Flop
always @(posedge clk) begin
    // OR gate: x OR ~or_ff
    or_out <= x | ~or_ff;
    // D Flip-Flop for OR output
    or_ff <= or_out;
end

// Three-input NOR Gate
assign z = ~(xor_ff | and_ff | or_ff);

endmodule