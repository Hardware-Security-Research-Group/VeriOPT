// Step 1: Declare the module and its ports
module TopModule(
    input  a,  // input port a
    input  b,  // input port b
    input  sel,  // input port sel
    output out  // output port out
);

// Step 2: Determine the multiplexer logic
// When sel = 0, out = a
// When sel = 1, out = b

// Step 3: Implement the multiplexer logic using Verilog
// Use a conditional statement to implement the multiplexer logic
// Assign the value of a or b to the output out based on the value of sel
assign out = (sel == 1'b0) ? a : b;  // Step 4: Write the Verilog code for the module
// Use the assign statement to assign the value of out based on the value of sel and the inputs a and b

endmodule