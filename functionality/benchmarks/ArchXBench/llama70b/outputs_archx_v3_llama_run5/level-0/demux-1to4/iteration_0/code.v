// Step 1: Define the module and its ports
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);
    // Implementation of 1-to-2 demultiplexer
    assign out0 = in & ~sel;
    assign out1 = in & sel;
endmodule

// Step 1: Define the module and its ports
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 2: Define the internal signals
    wire i_low, i_high;

    // Step 3: Instantiate the first demux_1to2 instance (Stage 1)
    // Instantiate the first demux_1to2 instance, labeled as u0
    demux_1to2 u0 (
        .in(in),         // Map the input in to the in port of u0
        .sel(sel[1]),    // Map the most significant bit of the select input sel[1] to the sel port of u0
        .out0(i_low),    // Map the output out0 of u0 to the internal signal i_low
        .out1(i_high)    // Map the output out1 of u0 to the internal signal i_high
    );

    // Step 4: Instantiate the second and third demux_1to2 instances (Stage 2)
    // Instantiate the second demux_1to2 instance, labeled as u1
    demux_1to2 u1 (
        .in(i_low),      // Map the internal signal i_low to the in port of u1
        .sel(sel[0]),    // Map the least significant bit of the select input sel[0] to the sel port of u1
        .out0(out0),     // Map the output out0 of u1 to the output out0 of the module
        .out1(out1)      // Map the output out1 of u1 to the output out1 of the module
    );

    // Instantiate the third demux_1to2 instance, labeled as u2
    demux_1to2 u2 (
        .in(i_high),     // Map the internal signal i_high to the in port of u2
        .sel(sel[0]),    // Map the least significant bit of the select input sel[0] to the sel port of u2
        .out0(out2),     // Map the output out0 of u2 to the output out2 of the module
        .out1(out3)      // Map the output out1 of u2 to the output out3 of the module
    );
endmodule