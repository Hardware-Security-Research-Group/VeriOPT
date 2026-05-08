// Define a NOT gate module
module not_gate (
    input  a,
    output out
);
    // Implementation of NOT gate
    assign out = ~a;
endmodule

// Define an AND gate module
module and_gate (
    input  a,
    input  b,
    output out
);
    // Implementation of AND gate
    assign out = a & b;
endmodule

// 1-to-2 Demultiplexer module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Step 1: Define the module
    // Step 1a: Define the module name and its parameters
    // Step 1b: Define the input and output ports with their respective widths
    // (already done in the module definition)

    // Step 2: Design the logic
    // Step 2a: Implement the logic for out0 using an AND gate and a NOT gate
    // Step 2b: Implement the logic for out1 using an AND gate

    // Step 3: Implement the logic using gates
    // Step 3a: Instantiate an inverter gate to invert the sel signal
    wire sel_inv;
    not_gate inv_sel (.a(sel), .out(sel_inv));

    // Step 3b: Instantiate two AND gates to implement the logic for out0 and out1
    and_gate and_out0 (.a(in), .b(sel_inv), .out(out0));
    and_gate and_out1 (.a(in), .b(sel), .out(out1));

    // Step 4: Connect the gates
    // Step 4a: Connect the input in to the AND gates
    // Step 4b: Connect the inverted sel signal to one of the AND gates
    // Step 4c: Connect the sel signal to the other AND gate
    // (already done in the instantiation of AND gates)

    // Step 5: Define the output signals
    // Step 5a: Define out0 as the output of the AND gate with the inverted sel signal
    // Step 5b: Define out1 as the output of the AND gate with the sel signal
    // (already done in the instantiation of AND gates)
endmodule