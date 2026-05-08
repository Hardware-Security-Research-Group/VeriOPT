// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,     // Step 1: Declare the module with inputs `in` and `enable`
    input        enable, // and outputs `out`
    output [3:0] out
);

// Step 2: Declare internal wires for NOT gate outputs
wire n_in0, n_in1;

// Step 3: Instantiate NOT gates
// NOT gate for in[0]
not u_not0 (.a(in[0]), .y(n_in0)); // Complement of in[0]

// NOT gate for in[1]
not u_not1 (.a(in[1]), .y(n_in1)); // Complement of in[1]

// Step 4: Instantiate AND gates to generate the one-hot outputs
// AND gate for out[0] = ~in[1] & ~in[0] & enable
and u_and0 (.a(n_in1), .b(n_in0), .c(enable), .y(out[0]));

// AND gate for out[1] = ~in[1] & in[0] & enable
and u_and1 (.a(n_in1), .b(in[0]), .c(enable), .y(out[1]));

// AND gate for out[2] = in[1] & ~in[0] & enable
and u_and2 (.a(in[1]), .b(n_in0), .c(enable), .y(out[2]));

// AND gate for out[3] = in[1] & in[0] & enable
and u_and3 (.a(in[1]), .b(in[0]), .c(enable), .y(out[3]));

endmodule