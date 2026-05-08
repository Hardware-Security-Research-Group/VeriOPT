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
    input  c,
    output y
);
    // Implementation of AND gate
    assign y = a & b & c;
endmodule

// Step 1: Define the decoder_2to4 module
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);
    // Step 2: Determine the logic for each output bit
    // out[0] = ~in[1] & ~in[0] & enable
    wire not_in1, not_in0;
    // Step 3: Implement the logic using NOT and AND gate instances
    // Use NOT gates to invert in[1] and in[0]
    not_gate not_in1_gate (.a(in[1]), .y(not_in1));
    not_gate not_in0_gate (.a(in[0]), .y(not_in0));
    // Use AND gate to combine the inverted signals with enable
    and_gate and_out0_gate (.a(not_in1), .b(not_in0), .c(enable), .y(out[0]));

    // out[1] = ~in[1] &  in[0] & enable
    // Use NOT gate to invert in[1]
    and_gate and_out1_gate (.a(not_in1), .b(in[0]), .c(enable), .y(out[1]));

    // out[2] =  in[1] & ~in[0] & enable
    // Use NOT gate to invert in[0]
    and_gate and_out2_gate (.a(in[1]), .b(not_in0), .c(enable), .y(out[2]));

    // out[3] =  in[1] &  in[0] & enable
    and_gate and_out3_gate (.a(in[1]), .b(in[0]), .c(enable), .y(out[3]));

    // Step 4: Use clear, named port mappings and instance labels for readability
    // Already done in the above steps

    // Step 5: Implement the design structurally using NOT and AND gate instances
    // Already done in the above steps
endmodule