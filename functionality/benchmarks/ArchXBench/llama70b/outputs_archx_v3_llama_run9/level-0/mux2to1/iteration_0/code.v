// Define the module mux_2to1 with the specified input and output ports
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Implementation step 1: Define the module (already done above)

// Implementation step 2: Implement the logic equation using basic gates
// The equation is: out = (in0 & ~sel) | (in1 & sel)
// This can be implemented using AND, OR, and NOT gates

// Implementation step 3: Use continuous assignment to implement the logic equation
// This can be done using the assign statement in Verilog
assign out = (in0 & ~sel) | (in1 & sel); // Implementing the logic equation using continuous assignment

// Implementation step 4: Avoid behavioral constructs
// This is already done by using gate-level or continuous assignments to implement the logic equation

// No additional implementation steps are required

endmodule