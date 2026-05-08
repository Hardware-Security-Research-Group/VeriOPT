// 2-to-1 Multiplexer Module
module mux2to1 (
    input wire a,      // 1-bit input a
    input wire b,      // 1-bit input b
    input wire sel,    // 1-bit select line
    output wire y      // 1-bit output
);
    // Step 1: Implement combinational logic for 2-to-1 MUX
    assign y = sel ? b : a;
endmodule

// 4-to-1 Multiplexer using three 2-to-1 Multiplexers
module mux_4to1 (
    input wire [3:0] in,   // 4-bit input bus
    input wire [1:0] sel,  // 2-bit select signal
    output wire out        // 1-bit output
);

    // Intermediate wires for first level of MUXes
    wire w1, w2;

    // Step 2: Instantiate 2-to-1 MUXes for the first level
    mux2to1 u0 (
        .a(in[0]),        // Connect in[0] to input a of u0
        .b(in[1]),        // Connect in[1] to input b of u0
        .sel(sel[0]),     // Connect sel[0] to select line of u0
        .y(w1)            // Connect output of u0 to intermediate wire w1
    );

    mux2to1 u1 (
        .a(in[2]),        // Connect in[2] to input a of u1
        .b(in[3]),        // Connect in[3] to input b of u1
        .sel(sel[0]),     // Connect sel[0] to select line of u1
        .y(w2)            // Connect output of u1 to intermediate wire w2
    );

    // Step 3: Instantiate 2-to-1 MUX for the second level
    mux2to1 u2 (
        .a(w1),           // Connect intermediate wire w1 to input a of u2
        .b(w2),           // Connect intermediate wire w2 to input b of u2
        .sel(sel[1]),     // Connect sel[1] to select line of u2
        .y(out)           // Connect output of u2 to the final output
    );

endmodule