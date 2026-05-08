// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,       // 2-bit binary input
    input        enable,   // 1-bit enable signal
    output [3:0] out       // 4-bit one-hot output
);

    // Step 2: Instantiate NOT Gates
    wire not_in1, not_in0;
    not u_not0 (not_in0, in[0]);  // NOT gate for in[0]
    not u_not1 (not_in1, in[1]);  // NOT gate for in[1]

    // Step 3: Instantiate AND Gates for each output bit
    and u_and0 (out[0], not_in1, not_in0, enable);  // AND gate for output bit 0
    and u_and1 (out[1], not_in1, in[0], enable);    // AND gate for output bit 1
    and u_and2 (out[2], in[1], not_in0, enable);    // AND gate for output bit 2
    and u_and3 (out[3], in[1], in[0], enable);      // AND gate for output bit 3

    // Step 4: The connections ensure each output is a one-hot encoding of the input,
    //         enabled by the enable signal.

endmodule