// Define the 1-to-2 Demultiplexer Module
module demux_1to2 (
    input in,        // 1-bit data input
    input sel,       // 1-bit select input
    output out0,     // Output channel 0
    output out1      // Output channel 1
);
    // Structural implementation using basic logic gates
    assign out0 = (sel == 0) ? in : 0;  // Output is 'in' when sel is 0
    assign out1 = (sel == 1) ? in : 0;  // Output is 'in' when sel is 1
endmodule

// Define the 1-to-4 Demultiplexer Module Using 1-to-2 Demultiplexers
module demux_1to4 (
    input in,        // 1-bit data input
    input [1:0] sel, // 2-bit select input
    output out0,     // Output active when sel = 00
    output out1,     // Output active when sel = 01
    output out2,     // Output active when sel = 10
    output out3      // Output active when sel = 11
);

    // Step 2: Instantiate the First Level of Demultiplexer
    wire i_low;    // Intermediate signal for lower part of the demux
    wire i_high;   // Intermediate signal for higher part of the demux
    demux_1to2 u0 (
        .in(in),
        .sel(sel[1]),
        .out0(i_low),
        .out1(i_high)
    );

    // Step 3: Instantiate the Second Level of Demultiplexers
    demux_1to2 u1 (
        .in(i_low),
        .sel(sel[0]),
        .out0(out0),
        .out1(out1)
    );

    demux_1to2 u2 (
        .in(i_high),
        .sel(sel[0]),
        .out0(out2),
        .out1(out3)
    );

endmodule