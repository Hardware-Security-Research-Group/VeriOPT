// 2-to-1 Multiplexer Module
module mux2to1 (
    input  wire a,      // First input
    input  wire b,      // Second input
    input  wire sel,    // Select signal
    output wire y       // Output
);
    // Implement the 2-to-1 MUX logic
    assign y = sel ? b : a;
endmodule

// 4-to-1 Multiplexer using mux2to1
module mux_4to1 (
    input  wire [3:0] in,  // 4-bit input bus
    input  wire [1:0] sel, // 2-bit select signal
    output wire       out  // 1-bit output
);

    // Declare wires for intermediate outputs
    wire mux1_out;  // Output of the first 2-to-1 MUX
    wire mux2_out;  // Output of the second 2-to-1 MUX
    wire final_out; // Output of the final 2-to-1 MUX

    // Step 2: Instantiate 2-to-1 Multiplexers (First Level)
    // mux2to1 Instance 1 (u0)
    mux2to1 u0 (
        .a(in[0]),        // Input 0
        .b(in[1]),        // Input 1
        .sel(sel[0]),     // Select line
        .y(mux1_out)      // Output
    );

    // mux2to1 Instance 2 (u1)
    mux2to1 u1 (
        .a(in[2]),        // Input 2
        .b(in[3]),        // Input 3
        .sel(sel[0]),     // Select line
        .y(mux2_out)      // Output
    );

    // Step 3: Second Level Multiplexer
    // mux2to1 Instance 3 (u2)
    mux2to1 u2 (
        .a(mux1_out),     // Output from u0
        .b(mux2_out),     // Output from u1
        .sel(sel[1]),     // Select line
        .y(final_out)     // Final output
    );

    // Step 4: Assign Final Output
    assign out = final_out;

endmodule