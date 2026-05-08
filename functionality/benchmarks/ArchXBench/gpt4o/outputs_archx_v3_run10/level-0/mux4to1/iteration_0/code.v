// Step 1: Define the 2-to-1 Multiplexer Submodule
module mux2to1 (
    input wire a,         // Input a
    input wire b,         // Input b
    input wire sel,       // Select signal
    output wire y         // Output y
);
    // Logic Implementation for the 2-to-1 MUX
    assign y = sel ? b : a;  // If sel is 1, y = b; if sel is 0, y = a
endmodule

// Step 2: Implement the 4-to-1 Multiplexer Using mux2to1
module mux_4to1 (
    input wire [3:0] in,  // 4-bit input bus
    input wire [1:0] sel, // 2-bit select signal
    output wire out       // 1-bit output
);

    // Declare internal wires for intermediate signals
    wire y0, y1;

    // First Level: Instantiate two mux2to1 modules
    mux2to1 u0 (
        .a(in[0]),       // Connect in[0] to input a of u0
        .b(in[1]),       // Connect in[1] to input b of u0
        .sel(sel[0]),    // Connect sel[0] to select input of u0
        .y(y0)           // Connect output y0 of u0 to intermediate wire y0
    );

    mux2to1 u1 (
        .a(in[2]),       // Connect in[2] to input a of u1
        .b(in[3]),       // Connect in[3] to input b of u1
        .sel(sel[0]),    // Connect sel[0] to select input of u1
        .y(y1)           // Connect output y1 of u1 to intermediate wire y1
    );

    // Second Level: Instantiate a third mux2to1 module
    mux2to1 u2 (
        .a(y0),          // Connect y0 to input a of u2
        .b(y1),          // Connect y1 to input b of u2
        .sel(sel[1]),    // Connect sel[1] to select input of u2
        .y(out)          // Connect output y of u2 to the output of mux_4to1
    );

endmodule