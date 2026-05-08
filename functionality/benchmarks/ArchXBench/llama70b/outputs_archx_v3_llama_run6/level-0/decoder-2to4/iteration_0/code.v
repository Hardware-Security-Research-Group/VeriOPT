// Define a NOT gate module
module not_gate(
    input  a,
    output  y
);
    assign y = ~a;
endmodule

// Define an AND gate module
module and_gate(
    input  a,
    input  b,
    output  y
);
    assign y = a & b;
endmodule

// Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);

    // Step 1: Declare NOT gate instances for in[1] and in[0]
    wire not_in1, not_in0;
    not_gate not_in1_gate(.a(in[1]), .y(not_in1));
    not_gate not_in0_gate(.a(in[0]), .y(not_in0));

    // Step 2: Declare NOT gate instances for enable
    wire not_enable;
    not_gate not_enable_gate(.a(enable), .y(not_enable));

    // Step 3: Declare AND gate instances for each output bit
    // out[0] = ~in[1] & ~in[0] & enable
    wire out0_and;
    and_gate out0_and_gate(.a(not_in1), .b(not_in0), .y(out0_and));
    and_gate out0_enable_and_gate(.a(out0_and), .b(enable), .y(out[0]));

    // out[1] = ~in[1] & in[0] & enable
    wire out1_and1, out1_and;
    and_gate out1_and1_gate(.a(not_in1), .b(in[0]), .y(out1_and1));
    and_gate out1_enable_and_gate(.a(out1_and1), .b(enable), .y(out[1]));

    // out[2] = in[1] & ~in[0] & enable
    wire out2_and1, out2_and;
    and_gate out2_and1_gate(.a(in[1]), .b(not_in0), .y(out2_and1));
    and_gate out2_enable_and_gate(.a(out2_and1), .b(enable), .y(out[2]));

    // out[3] = in[1] & in[0] & enable
    wire out3_and;
    and_gate out3_and_gate(.a(in[1]), .b(in[0]), .y(out3_and));
    and_gate out3_enable_and_gate(.a(out3_and), .b(enable), .y(out[3]));

endmodule