// Define 1-to-2 Demultiplexer module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Implementation of the 1-to-2 Demultiplexer
    assign out0 = in & ~sel; // Output 0 when sel is 0
    assign out1 = in & sel;  // Output 1 when sel is 1
endmodule

// Define 1-to-4 Demultiplexer module using 1-to-2 Demultiplexer instances
module demux_1to4 (
    input        in,     // 1-bit data input
    input  [1:0] sel,    // 2-bit select input
    output       out0,   // Active when sel = 2'b00
    output       out1,   // Active when sel = 2'b01
    output       out2,   // Active when sel = 2'b10
    output       out3    // Active when sel = 2'b11
);

    // Intermediate signals for the first level of demultiplexing
    wire i_low, i_high;

    // Step 2: Instantiate First Level 1-to-2 Demultiplexer
    // Splits 'in' into 'i_low' and 'i_high' based on 'sel[1]'
    demux_1to2 u0 (
        .in(in),
        .sel(sel[1]),
        .out0(i_low),
        .out1(i_high)
    );

    // Step 3: Instantiate Second Level 1-to-2 Demultiplexers
    // Further demultiplex 'i_low' based on 'sel[0]' for outputs 'out0' and 'out1'
    demux_1to2 u1 (
        .in(i_low),
        .sel(sel[0]),
        .out0(out0),
        .out1(out1)
    );

    // Further demultiplex 'i_high' based on 'sel[0]' for outputs 'out2' and 'out3'
    demux_1to2 u2 (
        .in(i_high),
        .sel(sel[0]),
        .out0(out2),
        .out1(out3)
    );

endmodule