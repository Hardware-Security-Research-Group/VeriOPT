// Step 1: Define the module and its ports
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

// Step 2: Determine the logic equations for the outputs
// out0 = in AND NOT(sel)
// out1 = in AND sel

// Step 3: Implement the logic equations using basic gates
// Use one inverter to generate NOT(sel)
// Use two AND gates to implement the logic equations for out0 and out1

// Step 4: Define the internal signals and wires
wire not_sel; // output of the inverter (NOT(sel))
wire out0_int; // internal signal for out0 (output of the first AND gate)
wire out1_int; // internal signal for out1 (output of the second AND gate)

// Step 5: Instantiate the basic gates
// Inverter: not_sel = NOT(sel)
not not_sel_gate(not_sel, sel); // Step 5.1: Instantiate the inverter
// AND gate 1: out0_int = in AND not_sel
and out0_and_gate(out0_int, in, not_sel); // Step 5.2: Instantiate the first AND gate
// AND gate 2: out1_int = in AND sel
and out1_and_gate(out1_int, in, sel); // Step 5.3: Instantiate the second AND gate

// Step 6: Assign the output signals
// out0 = out0_int
assign out0 = out0_int; // Step 6.1: Assign out0 to out0_int
// out1 = out1_int
assign out1 = out1_int; // Step 6.2: Assign out1 to out1_int

endmodule

// Define the NOT gate module
module not (
    output out,
    input  in
);
assign out = ~in;
endmodule

// Define the AND gate module
module and (
    output out,
    input  a,
    input  b
);
assign out = a & b;
endmodule