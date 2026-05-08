// Step 1: Define the NOT gate module
module not (
    output out,
    input in
);
    // Implementation of the NOT gate
    assign out = ~in;
endmodule

// Step 1: Define the AND gate module
module and (
    output out,
    input a,
    input b,
    input c
);
    // Implementation of the AND gate
    assign out = a & b & c;
endmodule

// Step 2-7: Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);
    // Step 3: Implement the logic for each output bit using NOT and AND gates
    // Create NOT gate instances to invert the in signals
    wire not_in1, not_in0;
    not u_not_in1 (.out(not_in1), .in(in[1])); // Step 3: Invert in[1]
    not u_not_in0 (.out(not_in0), .in(in[0])); // Step 3: Invert in[0]

    // Step 4: Connect the gates to form the decoder circuit
    // Create AND gate instances to perform the required logical operations
    and u_and_out0 (.out(out[0]), .a(not_in1), .b(not_in0), .c(enable)); // Step 4: out[0] = ~in[1] & ~in[0] & enable
    and u_and_out1 (.out(out[1]), .a(not_in1), .b(in[0]), .c(enable)); // Step 4: out[1] = ~in[1] & in[0] & enable
    and u_and_out2 (.out(out[2]), .a(in[1]), .b(not_in0), .c(enable)); // Step 4: out[2] = in[1] & ~in[0] & enable
    and u_and_out3 (.out(out[3]), .a(in[1]), .b(in[0]), .c(enable)); // Step 4: out[3] = in[1] & in[0] & enable
endmodule