// Step 1: Define the NOT gate module
module NOT (
    input  a,
    output y
);
    // Implement NOT gate logic
    assign y = ~a;
endmodule

// Step 1: Define the AND gate module
module AND (
    input  a,
    input  b,
    output y
);
    // Implement AND gate logic
    assign y = a & b;
endmodule

// Step 1: Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);
    // Step 2: Implement the logic for out[0]
    wire not_in1_0, not_in0_0, and_out0;
    NOT not_in1_0_not (in[1], not_in1_0);
    NOT not_in0_0_not (in[0], not_in0_0);
    AND and_out0_and (not_in1_0, not_in0_0, and_out0);
    AND out0_and (and_out0, enable, out[0]);

    // Step 3: Implement the logic for out[1]
    wire not_in1_1, and_out1;
    NOT not_in1_1_not (in[1], not_in1_1);
    AND and_out1_and (not_in1_1, in[0], and_out1);
    AND out1_and (and_out1, enable, out[1]);

    // Step 4: Implement the logic for out[2]
    wire and_out2;
    AND and_out2_and (in[1], not_in0_0, and_out2);
    AND out2_and (and_out2, enable, out[2]);

    // Step 5: Implement the logic for out[3]
    wire and_out3;
    AND and_out3_and (in[1], in[0], and_out3);
    AND out3_and (and_out3, enable, out[3]);
endmodule