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

// Step 2-5: Define the 1-to-4 demultiplexer module
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 3: Declare internal signals
    wire i_low, i_high;
    
    // Step 4: Stage 1 Demultiplexing
    // Instantiate the first 1-to-2 demultiplexer
    demux_1to2 u0 (
        .in(in),         // Input data
        .sel(sel[1]),    // Select input for the first demux level
        .out0(i_low),    // Output 0
        .out1(i_high)    // Output 1
    );
    
    // Step 5: Stage 2 Demultiplexing
    // Instantiate two more 1-to-2 demultiplexers
    demux_1to2 u1 (
        .in(i_low),      // Input data for the second demux level
        .sel(sel[0]),    // Select input for the second demux level
        .out0(out0),     // Output 0
        .out1(out1)      // Output 1
    );
    
    demux_1to2 u2 (
        .in(i_high),     // Input data for the third demux level
        .sel(sel[0]),    // Select input for the third demux level
        .out0(out2),     // Output 0
        .out1(out3)      // Output 1
    );
endmodule