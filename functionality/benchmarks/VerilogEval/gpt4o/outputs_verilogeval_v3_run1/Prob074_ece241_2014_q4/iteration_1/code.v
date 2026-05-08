module TopModule (
    input clk,
    input x,
    output z
);

// Step 1: Declare registers for D flip-flops
reg xor_ff;
reg and_ff;
reg or_ff;

// Step 2: Declare wires for gate outputs
wire xor_out;
wire and_out;
wire or_out;
wire nor_out;

// Fix: Initialize registers to zero at the start
initial begin
    xor_ff = 1'b0;
    and_ff = 1'b0;
    or_ff = 1'b0;
end

// Step 3: XOR Gate Logic
// XOR gate takes input x and xor_ff to produce xor_out
assign xor_out = x ^ xor_ff;

// Step 4: AND Gate Logic
// AND gate takes input x and complement of and_ff to produce and_out
assign and_out = x & ~and_ff;

// Step 5: OR Gate Logic
// OR gate takes input x and complement of or_ff to produce or_out
assign or_out = x | ~or_ff;

// Step 6: D Flip-Flop Logic
// Capture outputs of gates in flip-flops at the positive edge of clk
always @(posedge clk) begin
    xor_ff <= xor_out;
    and_ff <= and_out;
    or_ff <= or_out;
end

// Step 7: NOR Gate Logic
// NOR gate takes outputs of the D flip-flops to produce nor_out
assign nor_out = ~(xor_ff | and_ff | or_ff);

// Step 8: Assign the output of NOR gate to z
assign z = nor_out;

endmodule