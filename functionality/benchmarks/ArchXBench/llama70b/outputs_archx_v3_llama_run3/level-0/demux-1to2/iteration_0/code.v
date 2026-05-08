// Implementation Step 1: Module Declaration
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

// Implementation Step 5: Module Definition for NOT Gate
module not_gate (
    input  in,
    output out
);
    // Logic for NOT Gate
    assign out = ~in;
endmodule

// Implementation Step 5: Module Definition for AND Gate
module and_gate (
    input  in1,
    input  in2,
    output out
);
    // Logic for AND Gate
    assign out = in1 & in2;
endmodule

// Implementation Step 2: Inverter Declaration
wire not_sel; // Output of NOT Gate

// Implementation Step 3: AND Gate Declaration
// AND Gate 1 for out0
// AND Gate 2 for out1

// Implementation Step 4: Instantiation
not_gate not_sel_inst (.in(sel),.out(not_sel));
and_gate out0_inst (.in1(in),.in2(not_sel),.out(out0));
and_gate out1_inst (.in1(in),.in2(sel),.out(out1));

endmodule