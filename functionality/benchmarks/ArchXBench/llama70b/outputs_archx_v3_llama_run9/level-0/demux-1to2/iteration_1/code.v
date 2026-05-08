// Define the inverter module
// Fix: Define the not_module outside the demux_1to2 module
module not_module (output out, input in);
    // Fix: Use the assign statement to invert the input
    assign out = ~in;
endmodule

// Define the AND gate module
// Fix: Define the and_module outside the demux_1to2 module
module and_module (output out, input a, b);
    // Fix: Use the assign statement to perform the AND operation
    assign out = a & b;
endmodule

// Define the demux_1to2 module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

    // Instantiate the inverter
    // Fix: Connect the not_module instance to the sel input
    wire not_sel;
    not_module not_gate(not_sel, sel); // Instantiate the not_module

    // Instantiate the AND gates
    // Fix: Connect the and_module instances to the in and not_sel signals
    and_module and0_gate(out0, in, not_sel); // Instantiate the and_module for out0
    and_module and1_gate(out1, in, sel); // Instantiate the and_module for out1

endmodule