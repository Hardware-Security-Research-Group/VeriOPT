// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,     // Step 1b: Declare input port in0
    input  in1,     // Step 1b: Declare input port in1
    input  sel,     // Step 1b: Declare input port sel
    output out      // Step 1c: Declare output port out
);

    wire not_sel;   // Intermediate wire to hold NOT operation result
    wire and_in0;   // Intermediate wire to hold AND operation result for in0
    wire and_in1;   // Intermediate wire to hold AND operation result for in1

    // Step 2a: Implement NOT Gate using positional connections
    // Fix: Use positional connections for NOT gate
    not u_not (
        not_sel, // not_sel = ~sel
        sel
    );

    // Step 3a: Implement AND Gate for in0 & ~sel using positional connections
    // Fix: Use positional connections for AND gate
    and u_and0 (
        and_in0, // and_in0 = in0 & ~sel
        in0, 
        not_sel
    );

    // Step 3b: Implement AND Gate for in1 & sel using positional connections
    // Fix: Use positional connections for AND gate
    and u_and1 (
        and_in1, // and_in1 = in1 & sel
        in1, 
        sel
    );

    // Step 4a: Implement OR Gate to combine the results of the two AND gates using positional connections
    // Fix: Use positional connections for OR gate
    or u_or (
        out, // out = (in0 & ~sel) | (in1 & sel)
        and_in0, 
        and_in1
    );

endmodule