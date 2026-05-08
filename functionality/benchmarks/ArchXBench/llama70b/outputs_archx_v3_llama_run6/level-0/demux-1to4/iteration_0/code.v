// Step 1: Define the helper module demux_1to2
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);
    // Implement the 1-to-2 demultiplexer logic
    assign out0 = in & ~sel;
    assign out1 = in & sel;
endmodule

// Step 1 (continued): Define the module demux_1to4
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 2: Implement the first stage of demultiplexing
    // Instantiate the first demux_1to2 (u0) with in as its input, sel[1] as its select signal
    wire i_low, i_high;
    demux_1to2 u0 (.in(in), .sel(sel[1]), .out0(i_low), .out1(i_high));
    // This stage splits the input in into two paths based on sel[1]

    // Step 3: Implement the second stage of demultiplexing
    // Instantiate two more demux_1to2 instances (u1 and u2) for the second stage
    // u1 takes i_low as its input, sel[0] as its select signal, and outputs directly to out0 and out1
    demux_1to2 u1 (.in(i_low), .sel(sel[0]), .out0(out0), .out1(out1));
    // u2 takes i_high as its input, sel[0] as its select signal, and outputs directly to out2 and out3
    demux_1to2 u2 (.in(i_high), .sel(sel[0]), .out0(out2), .out1(out3));
    // This stage further splits the intermediate signals from the first stage based on sel[0]

    // Step 4 and 5: Ensure correct port mapping and finalize the module
    // The above instantiations and assignments ensure the correct functionality
    // of the demux_1to4 module as per the design specifications
endmodule