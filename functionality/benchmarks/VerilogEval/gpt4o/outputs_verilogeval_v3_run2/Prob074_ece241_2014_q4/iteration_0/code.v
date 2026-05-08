module TopModule (
    input clk,
    input x,
    output z
);

// Step 2: Declare Internal Registers
reg xor_ff = 0; // Flip-flop for XOR gate
reg and_ff = 0; // Flip-flop for AND gate
reg or_ff = 0;  // Flip-flop for OR gate

// Step 3: XOR Gate Logic
// Connect input x and xor_ff to XOR gate, store result in xor_ff
always @(posedge clk) begin
    xor_ff <= x ^ xor_ff; // XOR operation: x XOR previous xor_ff
end

// Step 4: AND Gate Logic
// Connect input x and complement of and_ff to AND gate, store result in and_ff
always @(posedge clk) begin
    and_ff <= x & ~and_ff; // AND operation: x AND complement of and_ff
end

// Step 5: OR Gate Logic
// Connect input x and complement of or_ff to OR gate, store result in or_ff
always @(posedge clk) begin
    or_ff <= x | ~or_ff; // OR operation: x OR complement of or_ff
end

// Step 6: NOR Gate Logic
// Connect xor_ff, and_ff, or_ff to NOR gate, result assigned to output z
assign z = ~(xor_ff | and_ff | or_ff); // NOR operation

endmodule