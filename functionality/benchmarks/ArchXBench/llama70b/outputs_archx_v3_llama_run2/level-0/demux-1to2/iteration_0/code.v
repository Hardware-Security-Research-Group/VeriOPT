// Step 1: Define the NOT gate module
module not_gate(
    input  a,
    output out
);
    // Implement the NOT gate logic
    assign out = ~a;
endmodule

// Step 1: Define the AND gate module
module and_gate(
    input  a,
    input  b,
    output out
);
    // Implement the AND gate logic
    assign out = a & b;
endmodule

// Step 1: Define the demux_1to2 module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Step 2: Implement the logic for out0
    // Use the design note out0 = in AND NOT(sel) to create the logic for out0
    wire not_sel; // Wire to hold the NOT of sel
    not_gate not_sel_inst (.a(sel), .out(not_sel)); // Instantiate the NOT gate
    and_gate out0_and_inst (.a(in), .b(not_sel), .out(out0)); // Instantiate the AND gate for out0

    // Step 3: Implement the logic for out1
    // Use the design note out1 = in AND sel to create the logic for out1
    and_gate out1_and_inst (.a(in), .b(sel), .out(out1)); // Instantiate the AND gate for out1
endmodule