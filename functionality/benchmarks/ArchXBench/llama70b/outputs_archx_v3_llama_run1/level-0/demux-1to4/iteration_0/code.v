// Define the 1-to-2 demultiplexer module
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

// Define the 1-to-4 demultiplexer module
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 1: Define the module and its ports
    // (already done above)

    // Step 2: Implement the first stage of demultiplexing
    // Instantiate a demux_1to2 module (u0) to split the input in into two intermediate signals i_low and i_high
    wire i_low, i_high; // Define the intermediate signals
    demux_1to2 u0 (.in(in), .sel(sel[1]), .out0(i_low), .out1(i_high)); // Instantiate demux_1to2

    // Step 3: Implement the second stage of demultiplexing
    // Instantiate two demux_1to2 modules (u1 and u2) to further demultiplex the intermediate signals i_low and i_high
    demux_1to2 u1 (.in(i_low), .sel(sel[0]), .out0(out0), .out1(out1)); // Instantiate demux_1to2
    demux_1to2 u2 (.in(i_high), .sel(sel[0]), .out0(out2), .out1(out3)); // Instantiate demux_1to2

    // Step 4: Define the intermediate signals
    // (already done above)
endmodule