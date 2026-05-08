// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,        // 2-bit binary input bus
    input        enable,    // 1-bit enable signal
    output [3:0] out        // 4-bit one-hot output bus
);

// Step 2: Declare Internal Wires for NOT Gates
wire in0_not; // Wire for the NOT of in[0]
wire in1_not; // Wire for the NOT of in[1]

// Step 3: Instantiate NOT Gates
not u_not0 (in0_not, in[0]); // in0_not = ~in[0]
not u_not1 (in1_not, in[1]); // in1_not = ~in[1]

// Step 4: Instantiate AND Gates for Output Logic
and u_and0 (out[0], in1_not, in0_not, enable); // out[0] = ~in[1] & ~in[0] & enable
and u_and1 (out[1], in1_not, in[0], enable);  // out[1] = ~in[1] &  in[0] & enable
and u_and2 (out[2], in[1], in0_not, enable);  // out[2] =  in[1] & ~in[0] & enable
and u_and3 (out[3], in[1], in[0], enable);   // out[3] =  in[1] &  in[0] & enable

endmodule