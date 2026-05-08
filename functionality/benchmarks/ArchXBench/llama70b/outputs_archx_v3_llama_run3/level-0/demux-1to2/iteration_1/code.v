// Implementation Step 1: Module Declaration for not_gate
// This module is defined at the top level as per the evaluator's suggestion
module not_gate (
    input  in,
    output out
);
    // Logic for NOT Gate
    assign out = ~in; // Implementing NOT gate logic
endmodule

// Implementation Step 2: Module Declaration for and_gate
// This module is defined at the top level as per the evaluator's suggestion
module and_gate (
    input  in1,
    input  in2,
    output out
);
    // Logic for AND Gate
    assign out = in1 & in2; // Implementing AND gate logic
endmodule

// Implementation Step 3: Module Declaration for demux_1to2
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Implementation Step 4: Inverter Declaration
    wire not_sel; // Output of NOT Gate
    
    // Implementation Step 5: AND Gate Declaration
    // AND Gate 1 for out0
    // AND Gate 2 for out1

    // Implementation Step 6: Instantiation
    // Instantiating not_gate module to generate NOT of sel
    not_gate not_sel_inst (.in(sel),.out(not_sel));
    // Instantiating and_gate module to generate out0
    and_gate out0_inst (.in1(in),.in2(not_sel),.out(out0));
    // Instantiating and_gate module to generate out1
    and_gate out1_inst (.in1(in),.in2(sel),.out(out1));
    
    // Fix: Moved not_gate and and_gate module definitions to top level
    // to address the error of unknown module types
endmodule