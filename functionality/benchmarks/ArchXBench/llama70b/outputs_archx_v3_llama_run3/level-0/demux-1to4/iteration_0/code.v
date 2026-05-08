// Define the 1-to-2 Demultiplexer module
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);
    // Step: Implement the 1-to-2 Demultiplexer logic
    assign out0 = in & ~sel;
    assign out1 = in & sel;
endmodule

// Define the 1-to-4 Demultiplexer module
module demux_1to4 (
    input        in,
    input  [1:0] sel,
    output       out0,
    output       out1,
    output       out2,
    output       out3
);
    // Step 1: Define the module and ports
    // (Already done above)

    // Step 2: Instantiate the First 1-to-2 Demultiplexer (Stage 1)
    wire i_low, i_high;  // Define the intermediate signals
    demux_1to2 u0 (  // Instantiate the first 1-to-2 Demultiplexer
        .in(in),     // Input signal
        .sel(sel[1]), // Select signal
        .out0(i_low), // Intermediate signal low
        .out1(i_high) // Intermediate signal high
    );

    // Step 3: Instantiate the Second 1-to-2 Demultiplexers (Stage 2)
    demux_1to2 u1 (  // Instantiate the second 1-to-2 Demultiplexer
        .in(i_low),  // Intermediate signal low
        .sel(sel[0]), // Select signal
        .out0(out0),  // Output signal 0
        .out1(out1)   // Output signal 1
    );
    demux_1to2 u2 (  // Instantiate the third 1-to-2 Demultiplexer
        .in(i_high), // Intermediate signal high
        .sel(sel[0]), // Select signal
        .out0(out2),  // Output signal 2
        .out1(out3)   // Output signal 3
    );

    // Step 4: Define the Intermediate Signals
    // (Already done above)

    // Step 5: Ensure Structural Composition
    // (Already done above, using only structural composition)
endmodule