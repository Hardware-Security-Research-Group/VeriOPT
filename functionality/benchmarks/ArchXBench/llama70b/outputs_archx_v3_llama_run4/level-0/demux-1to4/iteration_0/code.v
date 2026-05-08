// Step 1: Define the demux_1to2 module
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);
    // Implementation of demux_1to2
    assign out0 = in & ~sel;
    assign out1 = in & sel;
endmodule

// Step 2-6: Define the demux_1to4 module and its implementation
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 3: Define wires for intermediate signals
    // Define wires i_low and i_high to connect the output of the first demux stage to the inputs of the second demux stage
    wire i_low;
    wire i_high;

    // Step 4: Implement Stage 1 of the demultiplexer
    // Instantiate the first demux_1to2 module (labeled as u0) to split the input in into two intermediate signals i_low and i_high based on the most significant bit of the select signal sel[1]
    demux_1to2 u0 (.in(in),     .sel(sel[1]), .out0(i_low), .out1(i_high));

    // Step 5: Implement Stage 2 of the demultiplexer
    // Instantiate two more demux_1to2 modules (labeled as u1 and u2) to further demultiplex the intermediate signals i_low and i_high from Stage 1
    demux_1to2 u1 (.in(i_low),  .sel(sel[0]), .out0(out0),  .out1(out1));
    demux_1to2 u2 (.in(i_high), .sel(sel[0]), .out0(out2),  .out1(out3));
endmodule