// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input [99:0] in,  // 100-bit input vector
    output out_and,   // output of 100-input AND gate
    output out_or,     // output of 100-input OR gate
    output out_xor     // output of 100-input XOR gate
);

// Step 2: Implement the 100-input AND gate
// Use the Verilog reduction operator (&) to implement the 100-input AND gate
assign out_and = &in;  // Reduction AND operator (&) to implement 100-input AND gate

// Step 3: Implement the 100-input OR gate
// Use the Verilog reduction operator (|) to implement the 100-input OR gate
assign out_or = |in;   // Reduction OR operator (|) to implement 100-input OR gate

// Step 4: Implement the 100-input XOR gate
// Use the Verilog reduction operator (^) to implement the 100-input XOR gate
assign out_xor = ^in;  // Reduction XOR operator (^) to implement 100-input XOR gate

// No need for an always block as continuous assignment statements are sufficient

endmodule