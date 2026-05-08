// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

// step1: Define the module demux_1to2 with input and output ports
// This step is implicitly completed by the above module definition

// step2: Invert the select signal sel using a NOT gate
// Fix: Renamed the NOT gate module to not_gate to avoid conflict with the reserved keyword 'not'
wire not_sel; // wire to hold the inverted select signal
not_gate u_not_sel (not_sel, sel); // instantiate NOT gate

// step3: Generate out0 by combining in and NOT(sel) using an AND gate
// Fix: Renamed the AND gate module to and_gate to avoid conflict with the reserved keyword 'and'
and_gate u_and_out0 (out0, in, not_sel); // instantiate AND gate for out0

// step4: Generate out1 by combining in and sel using an AND gate
// Fix: Same as above, using the renamed and_gate module
and_gate u_and_out1 (out1, in, sel); // instantiate AND gate for out1

// step5: Use the instantiated gates to generate the final output signals out0 and out1
// This step is implicitly completed by the above AND gates

endmodule

// Helper module for NOT gate
// Fix: Renamed this module to not_gate to avoid conflict with the reserved keyword 'not'
module not_gate (
    output out,
    input  in
);
    // step: Invert the input signal
    assign out = ~in; // invert the input signal
endmodule

// Helper module for AND gate
// Fix: Renamed this module to and_gate to avoid conflict with the reserved keyword 'and'
module and_gate (
    output out,
    input  a,
    input  b
);
    // step: Perform AND operation on inputs
    assign out = a & b; // perform AND operation on inputs
endmodule