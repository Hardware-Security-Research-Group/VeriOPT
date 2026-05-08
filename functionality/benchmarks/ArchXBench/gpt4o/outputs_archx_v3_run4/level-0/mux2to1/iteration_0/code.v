// 2-to-1 Multiplexer using basic gates
module mux_2to1 (
    input  in0,  // 1-bit input
    input  in1,  // 1-bit input
    input  sel,  // 1-bit select signal
    output out   // 1-bit output (selected value)
);

    // Step 2: Intermediate Signal Declarations
    wire not_sel;   // Wire to hold the result of NOT operation on sel
    wire and0;      // Wire to hold the result of AND operation between in0 and not_sel
    wire and1;      // Wire to hold the result of AND operation between in1 and sel

    // Step 3: Implement the NOT Gate
    not U1 (not_sel, sel);  // Invert the select signal

    // Step 4: Implement the AND Gates
    and U2 (and0, in0, not_sel);  // AND gate for in0 and inverted sel
    and U3 (and1, in1, sel);      // AND gate for in1 and sel

    // Step 5: Implement the OR Gate
    or U4 (out, and0, and1);      // OR gate to combine the results of the AND gates

    // Step 6: Output assignment is directly done via OR gate, no additional step required

endmodule