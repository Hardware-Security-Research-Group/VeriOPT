// Step 1: Declare the module TopModule with the specified input and output ports
module TopModule(
    input a,
    input b,
    output out
);

// Step 2: Use a simple logical operation to implement the 2-input AND gate
// The AND operation will be true only if both inputs are 1
// This can be achieved using the bitwise AND operator (&) in Verilog
// Step 3: Assign the result of the AND operation to the output port out
// This assignment will be done using a continuous assignment statement in Verilog
assign out = a & b; // Implement the AND operation using the bitwise AND operator

endmodule