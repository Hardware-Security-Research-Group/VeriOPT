module TopModule(
    input clk,
    input x,
    output z
);

// Step 2: Declare Internal Signals
wire xor_out, and_out, or_out;
reg dff1_out, dff2_out, dff3_out;  // Flip-flop outputs

// Step 3: Instantiate Logic Gates
// XOR gate: Second input is the output of its corresponding D flip-flop
assign xor_out = x ^ dff1_out;

// AND gate: Second input is the complement of its corresponding D flip-flop's output
assign and_out = x & ~dff2_out;

// OR gate: Second input is the complement of its corresponding D flip-flop's output
assign or_out = x | ~dff3_out;

// Step 4: Instantiate D Flip-Flops
always @(posedge clk) begin
    // Assign the output of the XOR gate to the first D flip-flop
    dff1_out <= xor_out;
    // Assign the output of the AND gate to the second D flip-flop
    dff2_out <= and_out;
    // Assign the output of the OR gate to the third D flip-flop
    dff3_out <= or_out;
end

// Step 5: Instantiate the NOR Gate
// NOR gate with the outputs of the three D flip-flops as inputs
assign z = ~(dff1_out | dff2_out | dff3_out);

endmodule