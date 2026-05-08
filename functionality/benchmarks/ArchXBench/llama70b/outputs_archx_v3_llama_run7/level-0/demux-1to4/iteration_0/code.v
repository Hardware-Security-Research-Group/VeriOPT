// Define a 1-to-2 demultiplexer module
module demux_1to2 (
    input        in,
    input        sel,
    output       out0,
    output       out1
);
    // Implementation of the 1-to-2 demultiplexer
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
    // Step 1: Define the module and ports (already done above)

    // Step 2: Declare internal signals
    wire i_low;  // Intermediate output for lower half
    wire i_high; // Intermediate output for upper half

    // Step 3: Instantiate the first 1-to-2 demultiplexer (Stage 1)
    // Implementing the first stage of demultiplexing based on sel[1]
    demux_1to2 u0 (
        .in(in),     // Input to the first stage
        .sel(sel[1]), // Select signal for the first stage
        .out0(i_low), // Output for the lower half
        .out1(i_high) // Output for the upper half
    ); // End of the first stage instantiation

    // Step 4: Instantiate the second and third 1-to-2 demultiplexers (Stage 2)
    // Implementing the second stage of demultiplexing for the lower half
    demux_1to2 u1 (
        .in(i_low),  // Input from the first stage (lower half)
        .sel(sel[0]), // Select signal for the second stage
        .out0(out0),  // Output for out0
        .out1(out1)   // Output for out1
    ); // End of the second stage instantiation for the lower half

    // Implementing the second stage of demultiplexing for the upper half
    demux_1to2 u2 (
        .in(i_high), // Input from the first stage (upper half)
        .sel(sel[0]), // Select signal for the second stage
        .out0(out2),  // Output for out2
        .out1(out3)   // Output for out3
    ); // End of the second stage instantiation for the upper half

    // Step 5: Ensure structural composition (already done above)
endmodule