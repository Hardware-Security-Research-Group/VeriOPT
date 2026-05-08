// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,     // Step 1: Declare the module with inputs `in` and `enable`
    input        enable, // and outputs `out`
    output [3:0] out
);

// Step 2: Declare internal wires for NOT gate outputs
wire n_in0, n_in1;

// Step 3: Instantiate NOT gates using positional connections (Fix applied)
not u_not0 (n_in0, in[0]); // Complement of in[0] using positional connection

not u_not1 (n_in1, in[1]); // Complement of in[1] using positional connection

// Step 4: Instantiate AND gates using positional connections to generate the one-hot outputs (Fix applied)
and u_and0 (out[0], n_in1, n_in0, enable); // AND gate for out[0] using positional connection

and u_and1 (out[1], n_in1, in[0], enable); // AND gate for out[1] using positional connection

and u_and2 (out[2], in[1], n_in0, enable); // AND gate for out[2] using positional connection

and u_and3 (out[3], in[1], in[0], enable); // AND gate for out[3] using positional connection

endmodule