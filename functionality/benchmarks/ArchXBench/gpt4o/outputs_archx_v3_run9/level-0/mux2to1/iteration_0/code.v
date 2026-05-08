// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

    // Step 2: Declare internal wires
    wire nsel, and0, and1;

    // Step 3: Implement the NOT gate
    // Invert the select signal 'sel' and assign it to 'nsel'
    not (nsel, sel);

    // Step 4: Implement the first AND gate
    // Combine 'in0' and 'nsel' using an AND gate, result is stored in 'and0'
    and (and0, in0, nsel);

    // Step 5: Implement the second AND gate
    // Combine 'in1' and 'sel' using an AND gate, result is stored in 'and1'
    and (and1, in1, sel);

    // Step 6: Implement the OR gate
    // Combine 'and0' and 'and1' using an OR gate to produce the final output 'out'
    or (out, and0, and1);

endmodule