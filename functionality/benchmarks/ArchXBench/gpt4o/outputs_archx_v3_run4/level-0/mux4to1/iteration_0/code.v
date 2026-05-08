// 2-to-1 Multiplexer Module
module mux2to1 (
    input  wire a,    // First input
    input  wire b,    // Second input
    input  wire sel,  // Select signal
    output wire y     // Output
);
    // Logic to select between inputs a and b based on sel
    assign y = sel ? b : a;
endmodule

// 4-to-1 Multiplexer using 2-to-1 Multiplexers
module mux_4to1 (
    input  wire [3:0] in,  // 4-bit input bus
    input  wire [1:0] sel, // 2-bit select signal
    output wire       out  // 1-bit output
);

    // Intermediate signals for the first level of multiplexers
    wire mux_out_0; // Output of first 2-to-1 mux
    wire mux_out_1; // Output of second 2-to-1 mux

    // Step 3: First Level MUX Instances
    // Instance 1 (u0): Select between in[0] and in[1] using sel[0]
    mux2to1 u0 (
        .a(in[0]),
        .b(in[1]),
        .sel(sel[0]),
        .y(mux_out_0) // Connect to first intermediate wire
    );

    // Instance 2 (u1): Select between in[2] and in[3] using sel[0]
    mux2to1 u1 (
        .a(in[2]),
        .b(in[3]),
        .sel(sel[0]),
        .y(mux_out_1) // Connect to second intermediate wire
    );

    // Step 4: Second Level MUX Instance
    // Instance 3 (u2): Select between mux_out_0 and mux_out_1 using sel[1]
    mux2to1 u2 (
        .a(mux_out_0),
        .b(mux_out_1),
        .sel(sel[1]),
        .y(out) // Connect to output
    );

endmodule