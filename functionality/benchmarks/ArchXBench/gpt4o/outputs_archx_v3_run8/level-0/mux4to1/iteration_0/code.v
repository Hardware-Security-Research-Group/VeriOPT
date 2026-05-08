// 2-to-1 Multiplexer Module
module mux_2to1 (
    input  wire a,      // First input
    input  wire b,      // Second input
    input  wire sel,    // Select signal
    output wire y       // Output
);
    // Step 1: Implement 2-to-1 MUX logic
    assign y = sel ? b : a; // Select b if sel is 1, otherwise select a
endmodule

// 4-to-1 Multiplexer using mux2to1
module mux_4to1 (
    input  [3:0] in,    // 4-bit input bus
    input  [1:0] sel,   // 2-bit select signal
    output       out    // 1-bit output
);
    // Step 3: Create intermediate signals for interconnections
    wire y0, y1; // Intermediate signals between stages
    
    // Step 4: Instantiate the first layer of 2-to-1 MUXes
    mux_2to1 u0 (
        .a(in[0]), 
        .b(in[1]), 
        .sel(sel[0]), 
        .y(y0)      // Output to intermediate signal y0
    );
    
    mux_2to1 u1 (
        .a(in[2]), 
        .b(in[3]), 
        .sel(sel[0]), 
        .y(y1)      // Output to intermediate signal y1
    );
    
    // Step 5: Instantiate the second layer of 2-to-1 MUX
    mux_2to1 u2 (
        .a(y0), 
        .b(y1), 
        .sel(sel[1]), 
        .y(out)     // Final output
    );
endmodule