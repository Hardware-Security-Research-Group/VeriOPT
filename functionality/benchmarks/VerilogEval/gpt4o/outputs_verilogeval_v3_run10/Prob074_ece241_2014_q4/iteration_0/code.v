module TopModule(
    input clk,
    input x,
    output z
);

// Registers to hold the state of each flip-flop
reg xor_ff = 0;  // Flip-flop for XOR gate
reg and_ff = 0;  // Flip-flop for AND gate
reg or_ff = 0;   // Flip-flop for OR gate

// Wires to hold the output of each gate
wire xor_output;
wire and_output;
wire or_output;

// Step 3: XOR Gate and Flip-Flop
// XOR gate with inputs x and xor_ff
assign xor_output = x ^ xor_ff;
always @(posedge clk) begin
    xor_ff <= xor_output; // Update xor_ff with xor_output
end

// Step 4: AND Gate and Flip-Flop
// AND gate with inputs x and complemented and_ff
assign and_output = x & ~and_ff;
always @(posedge clk) begin
    and_ff <= and_output; // Update and_ff with and_output
end

// Step 5: OR Gate and Flip-Flop
// OR gate with inputs x and complemented or_ff
assign or_output = x | ~or_ff;
always @(posedge clk) begin
    or_ff <= or_output; // Update or_ff with or_output
end

// Step 6: Three-Input NOR Gate
// NOR gate with inputs from the outputs of the XOR, AND, and OR flip-flops
assign z = ~(xor_ff | and_ff | or_ff);

endmodule