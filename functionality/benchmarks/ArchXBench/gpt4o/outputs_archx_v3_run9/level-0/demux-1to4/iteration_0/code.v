// Define the 1-to-2 Demultiplexer Module
module demux_1to2 (
    input  in,       // 1-bit input
    input  sel,      // 1-bit select line
    output out0,     // Output active when sel = 0
    output out1      // Output active when sel = 1
);
    // Structural composition using basic gates
    assign out0 = ~sel & in; // Output 0 when sel is 0
    assign out1 = sel & in;  // Output 1 when sel is 1
endmodule

// Define the 1-to-4 Demultiplexer Module using 1-to-2 Demultiplexer Instances
module demux_1to4 (
    input        in,    // 1-bit data input
    input  [1:0] sel,   // 2-bit select input
    output       out0,  // Output active when sel = 2'b00
    output       out1,  // Output active when sel = 2'b01
    output       out2,  // Output active when sel = 2'b10
    output       out3   // Output active when sel = 2'b11
);

    // Step 2: Declare Intermediate Signals
    wire i_low;   // Intermediate output for lower half
    wire i_high;  // Intermediate output for upper half

    // Step 3: Instantiate the First Level Demultiplexer (Stage 1)
    demux_1to2 u0 (
        .in(in),          // Connect input
        .sel(sel[1]),     // Use the most significant bit of sel
        .out0(i_low),     // Output to lower intermediate signal
        .out1(i_high)     // Output to upper intermediate signal
    );

    // Step 4: Instantiate the Second Level Demultiplexers (Stage 2)
    demux_1to2 u1 (
        .in(i_low),       // Use lower intermediate signal as input
        .sel(sel[0]),     // Use the least significant bit of sel
        .out0(out0),      // Output when sel = 2'b00
        .out1(out1)       // Output when sel = 2'b01
    );

    demux_1to2 u2 (
        .in(i_high),      // Use upper intermediate signal as input
        .sel(sel[0]),     // Use the least significant bit of sel
        .out0(out2),      // Output when sel = 2'b10
        .out1(out3)       // Output when sel = 2'b11
    );

endmodule