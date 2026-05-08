// Step 1: Define the 1-to-2 Demultiplexer Module
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // Output active when sel = 0
    output out1   // Output active when sel = 1
);
    // Structural implementation using logic gates
    assign out0 = in & ~sel;
    assign out1 = in & sel;
endmodule

// Step 2: Instantiate 1-to-2 Demultiplexers in the 1-to-4 Demultiplexer Module
module demux_1to4 (
    input        in,    // 1-bit data input
    input  [1:0] sel,   // 2-bit select input
    output       out0,  // Output active when sel = 2'b00
    output       out1,  // Output active when sel = 2'b01
    output       out2,  // Output active when sel = 2'b10
    output       out3   // Output active when sel = 2'b11
);

    // Intermediate signals for stage 1 outputs
    wire i_low, i_high;

    // Step 3: Stage 1 Demultiplexing
    // Instantiate the first demux_1to2 (u0)
    demux_1to2 u0 (
        .in(in),
        .sel(sel[1]),
        .out0(i_low),   // Intermediate output for lower half
        .out1(i_high)   // Intermediate output for upper half
    );

    // Step 4: Stage 2 Demultiplexing
    // Instantiate the second demux_1to2 (u1)
    demux_1to2 u1 (
        .in(i_low),
        .sel(sel[0]),
        .out0(out0),    // Final output when sel = 2'b00
        .out1(out1)     // Final output when sel = 2'b01
    );

    // Instantiate the third demux_1to2 (u2)
    demux_1to2 u2 (
        .in(i_high),
        .sel(sel[0]),
        .out0(out2),    // Final output when sel = 2'b10
        .out1(out3)     // Final output when sel = 2'b11
    );

endmodule