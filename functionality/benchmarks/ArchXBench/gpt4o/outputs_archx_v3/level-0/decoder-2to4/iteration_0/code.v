// Step 1: Define the NOT gate module
module not_gate (
    input  a,
    output y
);
    assign y = ~a;
endmodule

// Step 1: Define the AND gate module
module and_gate (
    input  a,
    input  b,
    output y
);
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
    wire not_in1, not_in0;
    not_gate not_in1_gate (.a(in[1]), .y(not_in1));
    not_gate not_in0_gate (.a(in[0]), .y(not_in0));
    wire out0_enable;
    and_gate out0_and1 (.a(not_in1), .b(not_in0), .y(out0_enable));
    and_gate out0_and2 (.a(out0_enable), .b(enable), .y(out[0]));

    // out[1] = ~in[1] & in[0] & enable
    wire out1_enable;
    and_gate out1_and1 (.a(not_in1), .b(in[0]), .y(out1_enable));
    and_gate out1_and2 (.a(out1_enable), .b(enable), .y(out[1]));

    // out[2] = in[1] & ~in[0] & enable
    wire out2_enable;
    and_gate out2_and1 (.a(in[1]), .b(not_in0), .y(out2_enable));
    and_gate out2_and2 (.a(out2_enable), .b(enable), .y(out[2]));

    // out[3] = in[1] & in[0] & enable
    wire out3_enable;
    and_gate out3_and1 (.a(in[1]), .b(in[0]), .y(out3_enable));
    and_gate out3_and2 (.a(out3_enable), .b(enable), .y(out[3]));

endmodule