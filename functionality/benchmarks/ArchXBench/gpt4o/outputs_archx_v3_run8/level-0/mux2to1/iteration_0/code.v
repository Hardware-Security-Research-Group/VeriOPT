// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,   // Step 2: Define 1-bit input in0
    input  in1,   // Step 2: Define 1-bit input in1
    input  sel,   // Step 2: Define 1-bit select input sel
    output out    // Step 2: Define 1-bit output out
);

    // Step 3: Logic Implementation using basic gates
    wire not_sel;       // Wire to hold the inverted value of sel
    wire and0_out;      // Wire for output of AND gate combining in0 and ~sel
    wire and1_out;      // Wire for output of AND gate combining in1 and sel

    // Implement NOT gate
    not not_gate(not_sel, sel); // Invert sel

    // Implement AND gates
    and and_gate0(and0_out, in0, not_sel); // AND gate for in0 and ~sel
    and and_gate1(and1_out, in1, sel);     // AND gate for in1 and sel

    // Implement OR gate
    or or_gate(out, and0_out, and1_out);   // OR gate to combine the outputs of the AND gates

    // Step 4: Continuous assignment is handled by the gate-level modeling

endmodule