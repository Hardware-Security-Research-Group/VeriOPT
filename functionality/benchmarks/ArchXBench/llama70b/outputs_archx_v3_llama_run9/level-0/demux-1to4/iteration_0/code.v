// Step 6: Define the demux_1to2 Module
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);

// Implement the demux_1to2 Module
// Step 7: Implement the demux_1to2 Module using a simple logic gate (e.g., AND-OR)
assign out0 = in & ~sel;
assign out1 = in & sel;

endmodule

// Step 1: Define the Module and its Ports
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);

// Step 2: Declare Intermediate Signals
wire i_low;
wire i_high;

// Step 3: Instantiate the First-Stage Demux
// Instantiate a demux_1to2 module (u0) to split the in signal into two intermediate signals i_low and i_high based on sel[1]
demux_1to2 u0 (
    .in(in),     // Input signal
    .sel(sel[1]), // Select signal
    .out0(i_low), // Intermediate signal i_low
    .out1(i_high) // Intermediate signal i_high
);

// Step 4: Instantiate the Second-Stage Demuxes
// Instantiate two demux_1to2 modules (u1 and u2) to further demux the intermediate signals i_low and i_high using sel[0]
demux_1to2 u1 (
    .in(i_low),  // Intermediate signal i_low
    .sel(sel[0]), // Select signal
    .out0(out0),  // Output signal out0
    .out1(out1)   // Output signal out1
);

demux_1to2 u2 (
    .in(i_high), // Intermediate signal i_high
    .sel(sel[0]), // Select signal
    .out0(out2),  // Output signal out2
    .out1(out3)   // Output signal out3
);

// Step 5: Connect the Outputs
// The outputs are already connected in the instantiation of u1 and u2

endmodule