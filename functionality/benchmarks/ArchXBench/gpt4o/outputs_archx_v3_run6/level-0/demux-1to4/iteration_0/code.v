// Define the 1-to-2 demultiplexer module
module demux_1to2 (
    input  in,       // 1-bit input signal
    input  sel,      // 1-bit select signal
    output out0,     // Output active when sel = 0
    output out1      // Output active when sel = 1
);
    // Structural implementation of 1-to-2 demux
    assign out0 = in & ~sel;  // Forward input to out0 if sel is 0
    assign out1 = in & sel;   // Forward input to out1 if sel is 1
endmodule

// Define the 1-to-4 demultiplexer module using 1-to-2 demultiplexer instances
module demux_1to4 (
    input        in,      // 1-bit data input
    input  [1:0] sel,     // 2-bit select input
    output       out0,    // Output active when sel = 2'b00
    output       out1,    // Output active when sel = 2'b01
    output       out2,    // Output active when sel = 2'b10
    output       out3     // Output active when sel = 2'b11
);

    // Declare intermediate wires for connecting the demux stages
    wire i_low, i_high;

    // Step 1: Instantiate the first 1-to-2 demultiplexer
    demux_1to2 u0 (
        .in(in), 
        .sel(sel[1]), 
        .out0(i_low), 
        .out1(i_high)
    );
    // This demux splits 'in' into 'i_low' and 'i_high' based on 'sel[1]'

    // Step 2: Instantiate the second 1-to-2 demultiplexer
    demux_1to2 u1 (
        .in(i_low), 
        .sel(sel[0]), 
        .out0(out0), 
        .out1(out1)
    );
    // This demux further splits 'i_low' to 'out0' and 'out1' based on 'sel[0]'

    // Step 3: Instantiate the third 1-to-2 demultiplexer
    demux_1to2 u2 (
        .in(i_high), 
        .sel(sel[0]), 
        .out0(out2), 
        .out1(out3)
    );
    // This demux further splits 'i_high' to 'out2' and 'out3' based on 'sel[0]'

endmodule