module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

    // Fix: Correct logic for mux_in[0] using Karnaugh map
    // mux_in[0] should be '1' for cd = 01, 10, 11
    assign mux_in[0] = (c & ~d) | (~c & d); 

    // Fix: Ensure mux_in[1] is always 0
    assign mux_in[1] = 1'b0; 

    // Fix: Correct logic for mux_in[2] using Karnaugh map
    // mux_in[2] should be '1' for cd = 11
    assign mux_in[2] = c & d; 

    // Fix: Correct logic for mux_in[3] using Karnaugh map
    // mux_in[3] should be '1' for cd = 00, 10, 11
    assign mux_in[3] = c | (~d);

endmodule