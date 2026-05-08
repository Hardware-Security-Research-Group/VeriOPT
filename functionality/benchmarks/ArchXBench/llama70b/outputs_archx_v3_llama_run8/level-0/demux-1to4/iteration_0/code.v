// Define a 1-to-2 demultiplexer module
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);
    // Implementation of the 1-to-2 demultiplexer
    assign out0 = in & ~sel;
    assign out1 = in & sel;
endmodule

// Define the 1-to-4 demultiplexer module
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 1: Define the module and its ports (already done above)
    // Step 2: Declare intermediate signals
    wire i_low;  // Intermediate signal for the low output of the first demux
    wire i_high; // Intermediate signal for the high output of the first demux

    // Step 3: Instantiate the first demux instance (u0)
    // Instantiate a demux_1to2 instance named u0
    demux_1to2 u0 (
        .in(in),       // Input to the demux
        .sel(sel[1]),   // Select signal for the demux
        .out0(i_low),  // Low output of the demux
        .out1(i_high)  // High output of the demux
    ); // End of instantiation of u0

    // Step 4: Instantiate the second demux instances (u1 and u2)
    // Instantiate a demux_1to2 instance named u1 for the low output
    demux_1to2 u1 (
        .in(i_low),    // Input to the demux (low output of u0)
        .sel(sel[0]),   // Select signal for the demux
        .out0(out0),   // Low output of the demux (out0)
        .out1(out1)    // High output of the demux (out1)
    ); // End of instantiation of u1

    // Instantiate a demux_1to2 instance named u2 for the high output
    demux_1to2 u2 (
        .in(i_high),   // Input to the demux (high output of u0)
        .sel(sel[0]),   // Select signal for the demux
        .out0(out2),   // Low output of the demux (out2)
        .out1(out3)    // High output of the demux (out3)
    ); // End of instantiation of u2

    // Step 5: Ensure structural composition (already ensured by using only module instantiations)
endmodule