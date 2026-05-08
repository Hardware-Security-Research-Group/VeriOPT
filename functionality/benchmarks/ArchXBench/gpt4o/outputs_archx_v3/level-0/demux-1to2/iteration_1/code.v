// Define the NOT gate module (renamed to not_gate to avoid conflicts with built-in not operator)
module not_gate (
    output out,
    input  in
);
    // Assign the output to the negation of the input
    assign out = ~in; // Fix: renamed not module to not_gate
endmodule

// Define the AND gate module (renamed to and2 to avoid conflicts with built-in and operator)
module and2 (
    output out,
    input  a,
    input  b
);
    // Assign the output to the bitwise AND of the inputs
    assign out = a & b; // Fix: renamed and module to and2
endmodule

// Define the 1-to-2 demultiplexer module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

    // Define internal signals and wires
    wire not_sel; // Output of the NOT gate
    wire out0_int; // Internal signal for out0
    wire out1_int; // Internal signal for out1

    // Instantiate the NOT gate (using not_gate module)
    not_gate not_sel_gate(not_sel, sel); // Fix: using not_gate module instead of not

    // Instantiate the AND gates (using and2 module)
    and2 out0_and_gate(out0_int, in, not_sel); // Fix: using and2 module instead of and
    and2 out1_and_gate(out1_int, in, sel); // Fix: using and2 module instead of and

    // Assign the output signals
    assign out0 = out0_int; // Assign out0 to out0_int
    assign out1 = out1_int; // Assign out1 to out1_int

endmodule