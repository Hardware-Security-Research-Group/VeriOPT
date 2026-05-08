module TopModule(
    input clk,
    input x,
    output z
);

// Internal Signals
wire xor_out, and_out, or_out;
reg dff1_out, dff2_out, dff3_out;  // Flip-flop outputs

// Initial block to ensure flip-flops start at zero
// Fix: Explicitly initialize flip-flops to zero at the start of the simulation
initial begin
    dff1_out = 0;
    dff2_out = 0;
    dff3_out = 0;
end

// XOR gate: Second input is the output of its corresponding D flip-flop
assign xor_out = x ^ dff1_out;

// AND gate: Second input is the complement of its corresponding D flip-flop's output
assign and_out = x & ~dff2_out;

// OR gate: Second input is the complement of its corresponding D flip-flop's output
assign or_out = x | ~dff3_out;

// D Flip-Flops
always @(posedge clk) begin
    // Fix: Ensure D flip-flops are updated correctly on the positive edge of the clock
    dff1_out <= xor_out;
    dff2_out <= and_out;
    dff3_out <= or_out;
end

// NOR gate with the outputs of the three D flip-flops as inputs
assign z = ~(dff1_out | dff2_out | dff3_out);

endmodule