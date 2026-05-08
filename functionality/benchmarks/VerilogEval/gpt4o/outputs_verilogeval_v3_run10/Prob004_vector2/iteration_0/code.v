module TopModule(
    input  [31:0] in,  // 32-bit input
    output [31:0] out  // 32-bit output
);

    // Step 3: Reverse the byte order
    // - in[31:24] becomes out[7:0]
    // - in[23:16] becomes out[15:8]
    // - in[15:8] becomes out[23:16]
    // - in[7:0] becomes out[31:24]
    assign out = {in[7:0], in[15:8], in[23:16], in[31:24]};

endmodule