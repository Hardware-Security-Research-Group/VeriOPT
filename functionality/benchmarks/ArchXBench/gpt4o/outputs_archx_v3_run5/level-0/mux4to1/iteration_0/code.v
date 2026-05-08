// Define the 2-to-1 Multiplexer Module
module mux2to1 (
    input  wire input_a,  // 1-bit input A
    input  wire input_b,  // 1-bit input B
    input  wire sel,      // 1-bit select line
    output wire out       // 1-bit output
);
    // Implementation of 2-to-1 MUX using conditional operator
    assign out = sel ? input_b : input_a; // If sel is 1, select input_b; otherwise, select input_a
endmodule

// Define the 4-to-1 Multiplexer using the 2-to-1 MUX
module mux_4to1 (
    input  [3:0] in,   // 4-bit input bus (in[0] to in[3])
    input  [1:0] sel,  // 2-bit select signal (sel[1:0])
    output       out   // 1-bit output (selected value)
);

    // Declare intermediate wires for the outputs of the first-level multiplexers
    wire mux_out0, mux_out1;

    // Step 1: Instantiate the first level of 2-to-1 multiplexers
    // First mux2to1 instance (u0) to select between in[0] and in[1] using sel[0]
    mux2to1 u0 (
        .input_a(in[0]),   // Connect in[0] to input_a of u0
        .input_b(in[1]),   // Connect in[1] to input_b of u0
        .sel(sel[0]),      // Connect sel[0] to the select line of u0
        .out(mux_out0)     // Connect output of u0 to mux_out0
    );

    // Second mux2to1 instance (u1) to select between in[2] and in[3] using sel[0]
    mux2to1 u1 (
        .input_a(in[2]),   // Connect in[2] to input_a of u1
        .input_b(in[3]),   // Connect in[3] to input_b of u1
        .sel(sel[0]),      // Connect sel[0] to the select line of u1
        .out(mux_out1)     // Connect output of u1 to mux_out1
    );

    // Step 2: Instantiate the second level of 2-to-1 multiplexer
    // Third mux2to1 instance (u2) to select between mux_out0 and mux_out1 using sel[1]
    mux2to1 u2 (
        .input_a(mux_out0), // Connect mux_out0 to input_a of u2
        .input_b(mux_out1), // Connect mux_out1 to input_b of u2
        .sel(sel[1]),       // Connect sel[1] to the select line of u2
        .out(out)           // Connect output of u2 to final output out
    );

endmodule