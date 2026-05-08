// Step 1: Define the 1-to-2 demultiplexer module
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

// Step 2-4: Define the 1-to-4 demultiplexer module
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 3: Define the intermediate signals
    wire i_low, i_high;
    
    // Step 2: Instantiate the first 1-to-2 demultiplexer (u0)
    // to split the input into two intermediate signals based on sel[1]
    demux_1to2 u0 (.in(in),     .sel(sel[1]), .out0(i_low), .out1(i_high));
    
    // Step 3: Instantiate the second 1-to-2 demultiplexers (u1 and u2)
    // to feed each intermediate signal into a second-level demux using sel[0]
    demux_1to2 u1 (.in(i_low),  .sel(sel[0]), .out0(out0),  .out1(out1));
    demux_1to2 u2 (.in(i_high), .sel(sel[0]), .out0(out2),  .out1(out3));
endmodule