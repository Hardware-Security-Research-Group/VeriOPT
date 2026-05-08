// Definition of the 2-to-1 multiplexer module
module mux2to1(
    input a,      // First input
    input b,      // Second input
    input sel,    // Select signal
    output y      // Output
);
    // Implement the 2-to-1 MUX logic
    assign y = sel ? b : a; // If sel is 1, choose b; otherwise, choose a
endmodule

// Definition of the 4-to-1 multiplexer module using instances of mux2to1
module mux_4to1(
    input  [3:0] in,   // 4-bit input bus
    input  [1:0] sel,  // 2-bit select signal
    output       out   // 1-bit output
);
    // Wires to hold intermediate results between mux stages
    wire intermediate0, intermediate1;

    // Instantiate the first mux2to1 for selecting between in[0] and in[1]
    mux2to1 u0 (
        .a(in[0]),         // Connect in[0] to input a of the first mux
        .b(in[1]),         // Connect in[1] to input b of the first mux
        .sel(sel[0]),      // Use sel[0] for the select signal
        .y(intermediate0)  // Output the result to intermediate0
    );

    // Instantiate the second mux2to1 for selecting between in[2] and in[3]
    mux2to1 u1 (
        .a(in[2]),         // Connect in[2] to input a of the second mux
        .b(in[3]),         // Connect in[3] to input b of the second mux
        .sel(sel[0]),      // Use sel[0] for the select signal
        .y(intermediate1)  // Output the result to intermediate1
    );

    // Instantiate the third mux2to1 for final selection between intermediate results
    mux2to1 u2 (
        .a(intermediate0), // Connect intermediate0 to input a of the third mux
        .b(intermediate1), // Connect intermediate1 to input b of the third mux
        .sel(sel[1]),      // Use sel[1] for the select signal
        .y(out)            // Output the final result to out
    );
endmodule