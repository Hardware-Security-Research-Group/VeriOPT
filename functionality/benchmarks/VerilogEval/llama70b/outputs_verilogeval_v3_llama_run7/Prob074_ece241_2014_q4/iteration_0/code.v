// Step 1: Define the Module Interface
module TopModule(
    input  clk,  // 1-bit input clock signal
    input  x,    // 1-bit input signal
    output z     // 1-bit output signal
);

// Step 2: Declare Internal Signals and Registers
reg xor_out;    // output of XOR gate
reg and_out;    // output of AND gate
reg or_out;     // output of OR gate
reg xor_ff;     // output of XOR D flip-flop
reg and_ff;     // output of AND D flip-flop
reg or_ff;      // output of OR D flip-flop

// Step 3: Implement the XOR Gate
// Connect the first input of the XOR gate to the x input signal
// Connect the second input of the XOR gate to the output of the corresponding D flip-flop
assign xor_out = x ^ xor_ff;

// Step 4: Implement the AND Gate
// Connect the first input of the AND gate to the x input signal
// Connect the second input of the AND gate to the complemented output of the corresponding D flip-flop
assign and_out = x & ~and_ff;

// Step 5: Implement the OR Gate
// Connect the first input of the OR gate to the x input signal
// Connect the second input of the OR gate to the complemented output of the corresponding D flip-flop
assign or_out = x | ~or_ff;

// Step 6: Implement the D Flip-Flops
// Connect the clock input of each D flip-flop to the clk input signal
// Connect the data input of each D flip-flop to the output of the corresponding gate (XOR, AND, or OR)
// Initialize the D flip-flops to zero before the machine begins
always @(posedge clk) begin
    xor_ff <= xor_out;
    and_ff <= and_out;
    or_ff <= or_out;
end

// Initialize the D flip-flops to zero before the machine begins
initial begin
    xor_ff <= 1'b0;
    and_ff <= 1'b0;
    or_ff <= 1'b0;
end

// Step 7: Implement the NOR Gate
// Connect the three inputs of the NOR gate to the outputs of the D flip-flops
// Connect the output of the NOR gate to the z output signal
assign z = ~(xor_ff | and_ff | or_ff);

endmodule