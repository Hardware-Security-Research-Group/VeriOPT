// Step 1: Declare the module
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);

// Step 2: Design the logic for out0
// Invert sel to get not_sel
wire not_sel; // Inverter output
// Step 4: Instantiate the inverter
not not_sel_gate(not_sel, sel); // Instantiate an inverter to invert sel

// Step 3: Design the logic for out0 and out1
// AND in with not_sel to get out0
// AND in with sel to get out1
// Step 4: Instantiate the AND gates
and out0_gate(out0, in, not_sel); // Instantiate an AND gate for out0
and out1_gate(out1, in, sel); // Instantiate an AND gate for out1

// Define the inverter and AND gates as separate modules
// Step 5: Define the inverter module
not_module #(.WIDTH(1)) not_gate(not_sel, sel);
// Step 5: Define the AND gate module
and_module #(.WIDTH(1)) and0_gate(out0, in, not_sel);
and_module #(.WIDTH(1)) and1_gate(out1, in, sel);

// Define the inverter module
module not_module #(.WIDTH(1)) (output out, input in);
    assign out = ~in;
endmodule

// Define the AND gate module
module and_module #(.WIDTH(1)) (output out, input a, b);
    assign out = a & b;
endmodule

endmodule