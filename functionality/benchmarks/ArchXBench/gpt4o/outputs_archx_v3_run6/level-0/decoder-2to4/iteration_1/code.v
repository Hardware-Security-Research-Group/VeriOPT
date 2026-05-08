// Define the top-level module for the 2-to-4 decoder
module decoder_2to4 (
    input  [1:0] in,       // 2-bit binary input
    input        enable,   // Enable signal
    output [3:0] out       // 4-bit one-hot output
);

    // Step 2: Use NOT Gates for Input Inversion
    wire not_in0, not_in1;

    // Fix: Use positional port connections for NOT gates
    not u_not0 (not_in0, in[0]); // Invert in[0]
    not u_not1 (not_in1, in[1]); // Invert in[1]

    // Step 3: Use AND Gates for One-Hot Encoding
    // Fix: Use positional port connections for AND gates
    and u_and0 (out[0], not_in1, not_in0, enable); // out[0] = ~in[1] & ~in[0] & enable
    and u_and1 (out[1], not_in1, in[0], enable);  // out[1] = ~in[1] & in[0] & enable
    and u_and2 (out[2], in[1], not_in0, enable);  // out[2] = in[1] & ~in[0] & enable
    and u_and3 (out[3], in[1], in[0], enable);    // out[3] = in[1] & in[0] & enable

endmodule