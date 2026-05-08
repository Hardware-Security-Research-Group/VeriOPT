module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

    // Implementing mux_in[0]: Should be 1 for c = 1 (covers cd = 01, 11, 10)
    assign mux_in[0] = c; // This was correctly implemented initially

    // Implementing mux_in[1]: Always 0
    assign mux_in[1] = 1'b0; // This was correctly implemented initially

    // Implementing mux_in[2]: Should be 1 only when c = 1 and d = 1 (cd = 11)
    assign mux_in[2] = c & d; // This was correctly implemented initially

    // Fix for mux_in[3]: Should be 1 for c = 1 or (c = 0 and d = 0) (covers cd = 00, 11, 10)
    assign mux_in[3] = c | (~c & ~d); // Correct logic to match Karnaugh map

endmodule