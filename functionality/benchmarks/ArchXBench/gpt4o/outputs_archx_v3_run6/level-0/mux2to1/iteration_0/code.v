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

    // Step 2a: Implement NOT Gate
    not u_not (
        .a(sel), 
        .y(not_sel) // not_sel = ~sel
    );

    // Step 3a: Implement AND Gate for in0 & ~sel
    and u_and0 (
        .a(in0), 
        .b(not_sel), 
        .y(and_in0) // and_in0 = in0 & ~sel
    );

    // Step 3b: Implement AND Gate for in1 & sel
    and u_and1 (
        .a(in1), 
        .b(sel), 
        .y(and_in1) // and_in1 = in1 & sel
    );

    // Step 4a: Implement OR Gate to combine the results of the two AND gates
    or u_or (
        .a(and_in0), 
        .b(and_in1), 
        .y(out) // out = (in0 & ~sel) | (in1 & sel)
    );

endmodule