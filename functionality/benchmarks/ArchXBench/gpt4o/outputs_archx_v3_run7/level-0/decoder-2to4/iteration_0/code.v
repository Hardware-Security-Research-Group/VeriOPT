// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,     // 2-bit binary input
    input        enable, // 1-bit enable signal
    output [3:0] out     // 4-bit one-hot output
);

// Step 2: Declare Internal Wires for Inverted Inputs
wire not_in1;
wire not_in0;

// Step 3: Instantiate NOT Gates
// NOT gate for inverting in[1]
not not_gate1 (not_in1, in[1]);

// NOT gate for inverting in[0]
not not_gate0 (not_in0, in[0]);

// Step 4: Instantiate AND Gates for Output Logic
// AND gate for out[0] = ~in[1] & ~in[0] & enable
and and_gate0 (out[0], not_in1, not_in0, enable);

// AND gate for out[1] = ~in[1] & in[0] & enable
and and_gate1 (out[1], not_in1, in[0], enable);

// AND gate for out[2] = in[1] & ~in[0] & enable
and and_gate2 (out[2], in[1], not_in0, enable);

// AND gate for out[3] = in[1] & in[0] & enable
and and_gate3 (out[3], in[1], in[0], enable);

endmodule