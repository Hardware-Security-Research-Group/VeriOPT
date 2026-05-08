// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,    // 1-bit data input
    input  sel,   // 1-bit select input
    output out0,  // 1-bit output: active when sel = 0
    output out1   // 1-bit output: active when sel = 1
);

    // Step 2: Declare Internal Wire
    wire not_sel; // Wire to hold the inverted value of sel

    // Step 3: Implement the Inverter
    // Fix: Use positional port list for the not gate
    not u_not (not_sel, sel); // Positional port list: (output, input)

    // Step 4: Implement the AND Gates
    // First AND gate to generate out0
    // Fix: Use positional port list for the and gate
    and u_and0 (out0, in, not_sel); // Positional port list: (output, input1, input2)

    // Second AND gate to generate out1
    // Fix: Use positional port list for the and gate
    and u_and1 (out1, in, sel); // Positional port list: (output, input1, input2)

endmodule