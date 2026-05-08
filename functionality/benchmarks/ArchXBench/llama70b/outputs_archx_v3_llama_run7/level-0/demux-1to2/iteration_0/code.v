// NOT gate module
module not_gate (
    input  a,
    output out
);
    // Implementation of NOT gate
    assign out = ~a;
endmodule

// AND gate module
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
    // Step 1: Module Declaration
    // Module demux_1to2 is declared with input and output ports
    
    // Step 2: NOT Gate Instantiation
    // Instantiate a NOT gate to generate the inverse of the sel signal
    wire not_sel;
    not_gate not_gate_inst (.a(sel), .out(not_sel)); // not_sel = ~sel
    
    // Step 3: AND Gate Instantiation
    // Instantiate two AND gates to generate the outputs out0 and out1
    and_gate and_gate_out0 (.a(in), .b(not_sel), .out(out0)); // out0 = in & ~sel
    and_gate and_gate_out1 (.a(in), .b(sel), .out(out1)); // out1 = in & sel
    
    // Step 4: Structural Implementation
    // Connect the inputs and outputs of the gates to form the demultiplexer circuit
    // This is implicitly done by the connections between the gates and the output ports
endmodule