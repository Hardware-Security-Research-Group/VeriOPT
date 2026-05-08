module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

    // Step 1: Determine logic expressions from Karnaugh map
    // mux_in[0]: c | d
    // mux_in[1]: 0
    // mux_in[2]: 0
    // mux_in[3]: c | (~d)

    // Step 2: Implement logic for mux_in[0] using a 2-to-1 multiplexer
    assign mux_in[0] = c | d; // Expression for mux_in[0]

    // Step 3: Implement logic for mux_in[1] using a 2-to-1 multiplexer
    assign mux_in[1] = 1'b0; // Expression for mux_in[1] (always false)

    // Step 4: Implement logic for mux_in[2] using a 2-to-1 multiplexer
    assign mux_in[2] = 1'b0; // Expression for mux_in[2] (always false)

    // Step 5: Implement logic for mux_in[3] using a 2-to-1 multiplexer
    assign mux_in[3] = c | (~d); // Expression for mux_in[3]

    // Step 6: Connect outputs of 2-to-1 multiplexers to the inputs of the 4-to-1 multiplexer
    // This is already achieved by directly assigning calculated expressions to mux_in[3:0]

endmodule