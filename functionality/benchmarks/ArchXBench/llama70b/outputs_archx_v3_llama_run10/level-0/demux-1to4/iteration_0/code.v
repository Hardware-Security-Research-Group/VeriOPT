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

// Step 1: Define internal signals for the intermediate outputs
wire i_low;
wire i_high;

// Step 2: Instantiate the first stage demultiplexer
// Instantiate a demux_1to2 module as u0
demux_1to2 u0 (
    .in(in),      // input connected to in
    .sel(sel[1]), // select input connected to sel[1]
    .out0(i_low), // output 0 connected to i_low
    .out1(i_high) // output 1 connected to i_high
);

// Step 3: Instantiate the second stage demultiplexers
// Instantiate two demux_1to2 modules as u1 and u2
demux_1to2 u1 (
    .in(i_low),  // input connected to i_low
    .sel(sel[0]), // select input connected to sel[0]
    .out0(out0),  // output 0 connected to out0
    .out1(out1)   // output 1 connected to out1
);

demux_1to2 u2 (
    .in(i_high), // input connected to i_high
    .sel(sel[0]), // select input connected to sel[0]
    .out0(out2),  // output 0 connected to out2
    .out1(out3)   // output 1 connected to out3
);

endmodule