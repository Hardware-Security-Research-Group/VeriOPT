// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,       // 2-bit binary input
    input        enable,   // 1-bit enable signal
    output [3:0] out       // 4-bit one-hot output
);

// Step 2: Internal Signal Declaration
wire in_not_0; // Inverted value of in[0]
wire in_not_1; // Inverted value of in[1]

// Step 3: Invert Input Signals
// Fix: Corrected NOT gate instantiation using positional port connection
not u_not0 (in_not_0, in[0]); // Generates in_not_0 from in[0]

// Fix: Corrected NOT gate instantiation using positional port connection
not u_not1 (in_not_1, in[1]); // Generates in_not_1 from in[1]

// Step 4: Generate Output Signals
// Fix: Corrected AND gate instantiation using positional port connection
and u_and0 (out[0], in_not_1, in_not_0, enable); // Generates out[0]

// Fix: Corrected AND gate instantiation using positional port connection
and u_and1 (out[1], in_not_1, in[0], enable); // Generates out[1]

// Fix: Corrected AND gate instantiation using positional port connection
and u_and2 (out[2], in[1], in_not_0, enable); // Generates out[2]

// Fix: Corrected AND gate instantiation using positional port connection
and u_and3 (out[3], in[1], in[0], enable); // Generates out[3]

endmodule