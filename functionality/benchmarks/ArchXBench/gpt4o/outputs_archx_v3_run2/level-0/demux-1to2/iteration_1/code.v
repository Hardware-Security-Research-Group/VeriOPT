// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // Step 2: Define 1-bit data input
    input  sel,   // Step 2: Define 1-bit select input
    output out0,  // Step 2: Define 1-bit output, active when sel = 0
    output out1   // Step 2: Define 1-bit output, active when sel = 1
);

    // Step 3: Logic Implementation

    wire not_sel; // Intermediate wire for inverted select signal

    // Fix: Implement NOT gate using positional connections
    not (not_sel, sel); // NOT gate to invert the select signal

    // Fix: Implement AND gate for out0 using positional connections
    and (out0, in, not_sel); // AND gate for out0: out0 = in AND NOT(sel)

    // Fix: Implement AND gate for out1 using positional connections
    and (out1, in, sel); // AND gate for out1: out1 = in AND sel

endmodule