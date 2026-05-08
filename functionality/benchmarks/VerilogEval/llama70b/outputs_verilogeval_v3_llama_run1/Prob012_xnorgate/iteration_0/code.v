module TopModule(
    input a,  // Step 1: Define the module interface - input a
    input b,  // Step 1: Define the module interface - input b
    output out // Step 1: Define the module interface - output out
);

// Step 2: Understand the XNOR gate functionality
// The XNOR gate produces an output of 1 only when both inputs are the same (either both 0 or both 1)

// Step 3: Implement the XNOR gate logic
// Use a logical equation to implement the XNOR gate
// The XNOR gate can be represented using the following equation: out = a == b

// Step 4: Write the Verilog code
// Use the equation from Step 3 to assign the output
assign out = ~(a ^ b); // Using XOR and inverting the result to get XNOR

endmodule