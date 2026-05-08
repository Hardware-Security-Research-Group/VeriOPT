// Step 1: Define the Module Interface
module TopModule(
    input  clk,
    input  x,
    output z
);

// Step 2: Define the Internal Signals and Registers
reg xor_out, and_out, or_out; // Outputs of the gates
reg xor_ff, and_ff, or_ff; // Outputs of the D flip-flops

// Step 3: Implement the XOR Gate and D Flip-Flop
// Implement the XOR gate with x as one input and the output of the corresponding D flip-flop as the other input
assign xor_out = x ^ xor_ff;
// Connect the output of the XOR gate to the input of the corresponding D flip-flop
// Fix: Update the D flip-flop on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Initialize the D flip-flops directly using an initial block
    // is not needed here, instead we use the initial block outside the always block
    xor_ff <= xor_out;
end

// Step 4: Implement the AND Gate and D Flip-Flop
// Implement the AND gate with x as one input and the complemented output of the corresponding D flip-flop as the other input
assign and_out = x & ~and_ff;
// Connect the output of the AND gate to the input of the corresponding D flip-flop
// Fix: Update the D flip-flop on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Initialize the D flip-flops directly using an initial block
    // is not needed here, instead we use the initial block outside the always block
    and_ff <= and_out;
end

// Step 5: Implement the OR Gate and D Flip-Flop
// Implement the OR gate with x as one input and the complemented output of the corresponding D flip-flop as the other input
assign or_out = x | ~or_ff;
// Connect the output of the OR gate to the input of the corresponding D flip-flop
// Fix: Update the D flip-flop on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Initialize the D flip-flops directly using an initial block
    // is not needed here, instead we use the initial block outside the always block
    or_ff <= or_out;
end

// Step 6: Implement the NOR Gate
// Implement the NOR gate with the outputs of the three D flip-flops as inputs
assign z = ~(xor_ff | and_ff | or_ff);

// Fix: Initialize the D flip-flops directly using an initial block
initial begin
    xor_ff <= 1'b0;
    and_ff <= 1'b0;
    or_ff <= 1'b0;
end

endmodule