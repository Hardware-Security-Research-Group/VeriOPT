module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

    // Implementing mux_in[0]: Corresponds to ab = 00
    // Logic derived from the Karnaugh map for cd combinations when ab = 00
    assign mux_in[0] = (~c & d) | c;

    // Implementing mux_in[1]: Corresponds to ab = 01
    // Logic derived from the Karnaugh map for cd combinations when ab = 01
    assign mux_in[1] = (~c & d);

    // Implementing mux_in[2]: Corresponds to ab = 11
    // Logic derived from the Karnaugh map for cd combinations when ab = 11
    assign mux_in[2] = c & d;

    // Implementing mux_in[3]: Corresponds to ab = 10
    // Logic derived from the Karnaugh map for cd combinations when ab = 10
    assign mux_in[3] = c | (~c & ~d);

endmodule