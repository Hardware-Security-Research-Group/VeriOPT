// Verilog code for TopModule

// Step 1: Module Declaration
module TopModule (
    input a,   // Declare input a
    input b,   // Declare input b
    input c,   // Declare input c
    output w,  // Declare output w
    output x,  // Declare output x
    output y,  // Declare output y
    output z   // Declare output z
);

// Step 3: Direct Connections
assign w = a; // Connect input a to output w
assign x = b; // Connect input b to output x
assign y = b; // Connect input b to output y
assign z = c; // Connect input c to output z

endmodule