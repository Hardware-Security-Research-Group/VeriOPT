// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Step 1: Define the module and its ports
// The module is defined above with the specified ports: in0, in1, sel, and out.

// Step 2: Determine the logic for the multiplexer
// The multiplexer logic is given by the equation: y = (in0 & ~sel) | (in1 & sel)

// Step 3: Implement the logic using gate-level Verilog
// Step 4: Write the Verilog code
// Implement the logic using a continuous assignment statement
// Invert the sel signal using the ~ operator
// Perform AND operations between in0 and ~sel, and between in1 and sel
// Perform an OR operation between the two resulting signals
assign out = (in0 & ~sel) | (in1 & sel); // This line implements the multiplexer logic

endmodule