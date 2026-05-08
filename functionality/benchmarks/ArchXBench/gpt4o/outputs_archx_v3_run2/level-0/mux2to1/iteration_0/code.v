// 2-to-1 Multiplexer module
module mux_2to1 (
    input  in0,   // Step 1: Define inputs - 1-bit input
    input  in1,   // Step 1: Define inputs - 1-bit input
    input  sel,   // Step 1: Define input - 1-bit select signal
    output out    // Step 1: Define output - 1-bit output
);

    // Step 3: Use Basic Gates
    // Intermediate wires to hold logic results
    wire not_sel; // Holds the result of NOT operation on sel
    wire and0;    // Holds the result of AND operation (in0 & ~sel)
    wire and1;    // Holds the result of AND operation (in1 & sel)

    // Step 3: Use Basic Gates
    // NOT gate for sel
    assign not_sel = ~sel; // Implement the NOT operation

    // AND gate for (in0 & ~sel)
    assign and0 = in0 & not_sel; // Implement the first AND operation

    // AND gate for (in1 & sel)
    assign and1 = in1 & sel; // Implement the second AND operation

    // OR gate to combine the results of the two AND gates
    assign out = and0 | and1; // Implement the OR operation for final output

endmodule