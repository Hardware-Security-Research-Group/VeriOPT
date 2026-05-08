// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,    // 2-bit binary input
    input        enable, // Enable signal
    output [3:0] out    // 4-bit one-hot output
);

// Step 2: Gate Instantiation for NOT Gates
// Invert the input signals
wire n_in0, n_in1;
not not_gate0(n_in0, in[0]); // NOT gate for in[0]
not not_gate1(n_in1, in[1]); // NOT gate for in[1]

// Step 3: Gate Instantiation for AND Gates
// Implement the AND gates based on the truth table
and and_gate0(out[0], n_in1, n_in0, enable); // AND gate for out[0] = ~in[1] & ~in[0] & enable
and and_gate1(out[1], n_in1, in[0], enable); // AND gate for out[1] = ~in[1] & in[0] & enable
and and_gate2(out[2], in[1], n_in0, enable); // AND gate for out[2] = in[1] & ~in[0] & enable
and and_gate3(out[3], in[1], in[0], enable); // AND gate for out[3] = in[1] & in[0] & enable

endmodule