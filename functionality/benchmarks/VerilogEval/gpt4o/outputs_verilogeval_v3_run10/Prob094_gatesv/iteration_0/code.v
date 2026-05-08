module TopModule (
    input [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

    // Step 2: Compute out_both
    assign out_both[3] = 1'b0; // in[3] has no neighbor to the left
    assign out_both[2] = in[2] & in[3]; // Both in[2] and in[3]
    assign out_both[1] = in[1] & in[2]; // Both in[1] and in[2]
    assign out_both[0] = in[0] & in[1]; // Both in[0] and in[1]

    // Step 3: Compute out_any
    assign out_any[3] = in[3] | in[2]; // Either in[3] or in[2]
    assign out_any[2] = in[2] | in[1]; // Either in[2] or in[1]
    assign out_any[1] = in[1] | in[0]; // Either in[1] or in[0]
    assign out_any[0] = 1'b0; // in[0] has no neighbor to the right

    // Step 4: Compute out_different
    assign out_different[3] = in[3] ^ in[0]; // Different between in[3] and in[0] (wrap-around)
    assign out_different[2] = in[2] ^ in[3]; // Different between in[2] and in[3]
    assign out_different[1] = in[1] ^ in[2]; // Different between in[1] and in[2]
    assign out_different[0] = in[0] ^ in[1]; // Different between in[0] and in[1]

endmodule