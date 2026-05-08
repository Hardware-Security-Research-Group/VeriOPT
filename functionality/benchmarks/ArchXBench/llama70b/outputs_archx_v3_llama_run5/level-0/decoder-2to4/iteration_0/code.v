// Step 1: Define the NOT gate module
module not_gate (
    input  a,
    output y
);
    // Implementation of NOT gate
    assign y = ~a;
endmodule

// Step 1: Define the AND gate module
module and_gate (
    input  a,
    input  b,
    output y
);
    // Implementation of AND gate
    assign y = a & b;
endmodule

// Step 1: Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);
    // Step 2: Determine the logic for each output bit
    // out[0] = ~in[1] & ~in[0] & enable
    // out[1] = ~in[1] & in[0] & enable
    // out[2] = in[1] & ~in[0] & enable
    // out[3] = in[1] & in[0] & enable

    // Step 3: Implement the logic using NOT and AND gate instances
    wire not_in1, not_in0; // Inverted input bits
    wire out0, out1, out2, out3; // Output bits

    // Step 4: Create instances of NOT gates to invert input bits
    not_gate not_in1_gate (.a(in[1]), .y(not_in1)); // Invert in[1]
    not_gate not_in0_gate (.a(in[0]), .y(not_in0)); // Invert in[0]

    // Step 5: Create instances of AND gates to produce output bits
    and_gate out0_and (.a(not_in1), .b(not_in0), .y(out0_tmp)); // ~in[1] & ~in[0]
    and_gate out1_and (.a(not_in1), .b(in[0]), .y(out1_tmp)); // ~in[1] & in[0]
    and_gate out2_and (.a(in[1]), .b(not_in0), .y(out2_tmp)); // in[1] & ~in[0]
    and_gate out3_and (.a(in[1]), .b(in[0]), .y(out3_tmp)); // in[1] & in[0]

    // Step 6: Connect AND gate outputs to final output bits with enable
    and_gate out0_enable (.a(out0_tmp), .b(enable), .y(out[0])); // out[0] = ~in[1] & ~in[0] & enable
    and_gate out1_enable (.a(out1_tmp), .b(enable), .y(out[1])); // out[1] = ~in[1] & in[0] & enable
    and_gate out2_enable (.a(out2_tmp), .b(enable), .y(out[2])); // out[2] = in[1] & ~in[0] & enable
    and_gate out3_enable (.a(out3_tmp), .b(enable), .y(out[3])); // out[3] = in[1] & in[0] & enable
endmodule