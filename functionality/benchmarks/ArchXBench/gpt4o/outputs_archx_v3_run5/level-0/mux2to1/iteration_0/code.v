// 2-to-1 Multiplexer using basic gates
module mux_2to1 (
    input  in0,  // 1-bit input
    input  in1,  // 1-bit input
    input  sel,  // 1-bit select signal
    output out   // 1-bit output (selected value)
);

    // Step 2: Implement the MUX logic using basic gates

    wire not_sel;  // Intermediate wire for NOT operation
    wire and0;     // Intermediate wire for AND operation with in0
    wire and1;     // Intermediate wire for AND operation with in1

    // Substep 2a: Use a NOT gate to create the complement of the `sel` signal
    not u_not(not_sel, sel);

    // Substep 2b: Use AND gates for input selection
    and u_and0(and0, in0, not_sel);  // AND `in0` with `~sel`
    and u_and1(and1, in1, sel);      // AND `in1` with `sel`

    // Substep 2c: Use an OR gate to combine the outputs of the AND gates
    or u_or(out, and0, and1);  // OR the results to produce the final output `out`

endmodule