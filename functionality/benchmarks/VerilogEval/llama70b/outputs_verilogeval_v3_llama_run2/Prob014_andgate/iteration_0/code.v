// Step 1: Define the module interface
module TopModule(
    // Input ports: a (1-bit), b (1-bit)
    input a,
    input b,
    // Output port: out (1-bit)
    output out
);

// Step 2: Implement the 2-input AND gate logic
// Use a logical AND operation to combine the inputs a and b
// Step 3: Write the Verilog code for the AND gate
// Use the Verilog syntax to implement the AND gate logic
// Use the assignment operator (=) to assign the result of the AND operation to the output port out
assign out = a & b; // Implement the AND gate logic and assign the result to the output port out

endmodule