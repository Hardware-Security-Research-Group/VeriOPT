// Define a 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // Output 0
    output out1   // Output 1
);
    // Implementation of 1-to-2 demultiplexer logic
    assign out0 = ~sel & in; // Route in to out0 when sel is 0
    assign out1 = sel & in;  // Route in to out1 when sel is 1
endmodule

// Define the 1-to-4 Demultiplexer using 1-to-2 Demultiplexer instances
module demux_1to4 (
    input  in,          // 1-bit data input
    input  [1:0] sel,   // 2-bit select input
    output out0,        // Output 0, active when sel = 2'b00
    output out1,        // Output 1, active when sel = 2'b01
    output out2,        // Output 2, active when sel = 2'b10
    output out3         // Output 3, active when sel = 2'b11
);

    // Intermediate signals for connecting demux stages
    wire i_low, i_high;

    // Step 1: Instantiate the first level 1-to-2 demultiplexer (u0)
    demux_1to2 u0 (
        .in(in),
        .sel(sel[1]),   // Use the most significant bit of sel
        .out0(i_low),   // Intermediate output when sel[1] = 0
        .out1(i_high)   // Intermediate output when sel[1] = 1
    );

    // Step 2: Instantiate the second level 1-to-2 demultiplexer (u1)
    demux_1to2 u1 (
        .in(i_low),     // Connect i_low from u0
        .sel(sel[0]),   // Use the least significant bit of sel
        .out0(out0),    // Final output when sel = 2'b00
        .out1(out1)     // Final output when sel = 2'b01
    );

    // Step 3: Instantiate the second level 1-to-2 demultiplexer (u2)
    demux_1to2 u2 (
        .in(i_high),    // Connect i_high from u0
        .sel(sel[0]),   // Use the least significant bit of sel
        .out0(out2),    // Final output when sel = 2'b10
        .out1(out3)     // Final output when sel = 2'b11
    );

endmodule