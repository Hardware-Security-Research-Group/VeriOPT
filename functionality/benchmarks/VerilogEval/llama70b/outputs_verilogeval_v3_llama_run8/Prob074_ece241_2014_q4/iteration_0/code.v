module TopModule(
    input  clk,
    input  x,
    output z
);

// Step 2: Declare the internal signals and registers
reg xor_ff_out, and_ff_out, or_ff_out;
reg xor_out, and_out, or_out;

// Step 3: Implement the XOR gate
// The first input to the XOR gate is x, and the second input is the output of the corresponding D flip-flop (xor_ff_out)
assign xor_out = x ^ xor_ff_out;

// Step 4: Implement the AND gate
// The first input to the AND gate is x, and the second input is the complemented output of the corresponding D flip-flop (~and_ff_out)
assign and_out = x & ~and_ff_out;

// Step 5: Implement the OR gate
// The first input to the OR gate is x, and the second input is the complemented output of the corresponding D flip-flop (~or_ff_out)
assign or_out = x | ~or_ff_out;

// Step 6: Implement the D flip-flops
// The D flip-flops are triggered on the positive edge of the clock
always @(posedge clk) begin
    // The inputs to the D flip-flops are the outputs of the XOR, AND, and OR gates respectively
    // The outputs of the D flip-flops are stored in the internal registers (xor_ff_out, and_ff_out, or_ff_out)
    xor_ff_out <= xor_out;
    and_ff_out <= and_out;
    or_ff_out <= or_out;
end

// Step 7: Implement the NOR gate
// The inputs to the NOR gate are the outputs of the D flip-flops (xor_ff_out, and_ff_out, or_ff_out)
// The output of the NOR gate is assigned to the output port z
assign z = ~(xor_ff_out | and_ff_out | or_ff_out);

// Step 8: Initialize the D flip-flops
// Use the initial block to initialize the D flip-flops to zero before the machine begins
initial begin
    xor_ff_out = 1'b0;
    and_ff_out = 1'b0;
    or_ff_out = 1'b0;
end

endmodule