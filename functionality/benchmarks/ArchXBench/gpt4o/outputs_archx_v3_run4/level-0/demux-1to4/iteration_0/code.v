// Define the 1-to-2 demultiplexer module
module demux_1to2 (
    input in,          // 1-bit data input
    input sel,         // 1-bit select input
    output out0,       // Output for sel = 0
    output out1        // Output for sel = 1
);
    // Implement the 1-to-2 demux logic using structural Verilog
    assign out0 = in & ~sel;  // Route 'in' to 'out0' when sel is 0
    assign out1 = in & sel;   // Route 'in' to 'out1' when sel is 1
endmodule

// Define the 1-to-4 demultiplexer module using 1-to-2 demultiplexers
module demux_1to4 (
    input in,           // 1-bit data input
    input [1:0] sel,    // 2-bit select input
    output out0,        // Active when sel = 2'b00
    output out1,        // Active when sel = 2'b01
    output out2,        // Active when sel = 2'b10
    output out3         // Active when sel = 2'b11
);

    // Intermediate signals for first stage outputs
    wire i_low, i_high;

    // Step 3: Instantiate the first 1-to-2 demultiplexer (Stage 1)
    demux_1to2 u0 (
        .in(in), 
        .sel(sel[1]), 
        .out0(i_low), 
        .out1(i_high)
    );

    // Step 4: Instantiate the second 1-to-2 demultiplexer (Stage 2)
    demux_1to2 u1 (
        .in(i_low), 
        .sel(sel[0]), 
        .out0(out0), 
        .out1(out1)
    );

    // Step 4: Instantiate the third 1-to-2 demultiplexer (Stage 2)
    demux_1to2 u2 (
        .in(i_high), 
        .sel(sel[0]), 
        .out0(out2), 
        .out1(out3)
    );

endmodule