// Define a NOT gate module
module not_gate (
    input  a,
    output y
);
    // Implementation of NOT gate
    assign y = ~a;
endmodule

// Define an AND gate module
module and_gate (
    input  a,
    input  b,
    output y
);
    // Implementation of AND gate
    assign y = a & b;
endmodule

// 1-to-2 Demultiplexer module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Step 1: Declare the module (already done)

    // Step 2: Design the logic for out0
    // Instantiate a NOT gate to invert sel
    wire sel_not;
    not_gate not_gate_sel (
        .a(sel),
        .y(sel_not)
    );
    // Instantiate an AND gate to AND in with inverted sel
    and_gate and_gate_out0 (
        .a(in),
        .b(sel_not),
        .y(out0)
    );

    // Step 3: Design the logic for out1
    // Instantiate an AND gate to AND in with sel
    and_gate and_gate_out1 (
        .a(in),
        .b(sel),
        .y(out1)
    );

    // Step 4: Instantiate the gates (already done)
endmodule