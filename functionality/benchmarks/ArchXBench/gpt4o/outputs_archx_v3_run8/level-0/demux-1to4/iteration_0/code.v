// 1-to-2 Demultiplexer Module
module demux_1to2 (
    input in,       // 1-bit data input
    input sel,      // 1-bit select input
    output out0,    // Output active when sel = 0
    output out1     // Output active when sel = 1
);
    // Step 2: Implement the 1-to-2 demultiplexer logic
    assign out0 = (sel == 0) ? in : 0; // Route input to out0 when sel is 0
    assign out1 = (sel == 1) ? in : 0; // Route input to out1 when sel is 1
endmodule

// 1-to-4 Demultiplexer Module using 1-to-2 Demultiplexers
module demux_1to4 (
    input in,          // 1-bit data input
    input [1:0] sel,   // 2-bit select input
    output out0,       // Output active when sel = 2'b00
    output out1,       // Output active when sel = 2'b01
    output out2,       // Output active when sel = 2'b10
    output out3        // Output active when sel = 2'b11
);
    // Step 4: Declare intermediate signals
    wire i_low, i_high;

    // Step 5: Instantiate the first level demultiplexer
    demux_1to2 u0 (
        .in(in), 
        .sel(sel[1]), 
        .out0(i_low), 
        .out1(i_high)
    );

    // Step 6: Instantiate the second level demultiplexers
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