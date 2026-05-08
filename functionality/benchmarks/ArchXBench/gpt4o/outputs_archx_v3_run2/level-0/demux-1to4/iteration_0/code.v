// Step 1: Define the 1-to-2 Demultiplexer Module
module demux_1to2 (
    input  in,      // 1-bit data input
    input  sel,     // 1-bit select input
    output out0,    // Output active when sel = 0
    output out1     // Output active when sel = 1
);
    assign out0 = in & ~sel; // Active when sel is 0
    assign out1 = in & sel;  // Active when sel is 1
endmodule

// Step 2: Define the 1-to-4 Demultiplexer Module
module demux_1to4 (
    input        in,       // 1-bit data input
    input  [1:0] sel,      // 2-bit select input
    output       out0,     // Output active when sel = 00
    output       out1,     // Output active when sel = 01
    output       out2,     // Output active when sel = 10
    output       out3      // Output active when sel = 11
);

    // Step 3: Instantiate Intermediate Signals
    wire i_low, i_high; // Intermediate signals for the first demux outputs

    // Step 4: Instantiate First 1-to-2 Demultiplexer (Stage 1)
    demux_1to2 u0 (
        .in(in),
        .sel(sel[1]),  // Use the most significant bit of sel for the first demux
        .out0(i_low),  // Connect to intermediate signal i_low
        .out1(i_high)  // Connect to intermediate signal i_high
    );

    // Step 5: Instantiate Second-Level 1-to-2 Demultiplexers (Stage 2)
    demux_1to2 u1 (
        .in(i_low),
        .sel(sel[0]),  // Use the least significant bit of sel for the second-level demux
        .out0(out0),   // Connect to output out0
        .out1(out1)    // Connect to output out1
    );
    
    demux_1to2 u2 (
        .in(i_high),
        .sel(sel[0]),  // Use the least significant bit of sel for the second-level demux
        .out0(out2),   // Connect to output out2
        .out1(out3)    // Connect to output out3
    );

endmodule