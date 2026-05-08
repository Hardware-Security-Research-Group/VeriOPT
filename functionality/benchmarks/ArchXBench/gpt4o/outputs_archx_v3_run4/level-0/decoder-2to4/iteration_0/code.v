// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,        // 2-bit binary input
    input        enable,    // 1-bit enable signal
    output [3:0] out        // 4-bit one-hot output
);

    // Step 2a: Declare wires for inverted input signals
    wire in_not0, in_not1;

    // Step 2a: NOT gate instances to invert input bits
    not u_not0 (in_not0, in[0]); // in_not0 = ~in[0]
    not u_not1 (in_not1, in[1]); // in_not1 = ~in[1]

    // Step 3a: AND gate instances to generate one-hot encoded outputs
    // Step 3b: Implement logic for each output bit
    and u_and0 (out[0], in_not1, in_not0, enable); // out[0] = ~in[1] & ~in[0] & enable
    and u_and1 (out[1], in_not1, in[0], enable);  // out[1] = ~in[1] &  in[0] & enable
    and u_and2 (out[2], in[1], in_not0, enable);  // out[2] =  in[1] & ~in[0] & enable
    and u_and3 (out[3], in[1], in[0], enable);    // out[3] =  in[1] &  in[0] & enable

endmodule