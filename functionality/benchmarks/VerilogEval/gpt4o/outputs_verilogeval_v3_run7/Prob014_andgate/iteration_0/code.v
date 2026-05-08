// Verilog implementation of a 2-input AND gate

// Step 1: Declare the module named 'TopModule'
module TopModule (
    input a,  // Input 'a'
    input b,  // Input 'b'
    output out // Output 'out'
);

// Step 2: Define the AND gate logic
// Step 3: Connect inputs 'a' and 'b' to the logic
// Step 4: Assign the result of the AND operation to the output 'out'
assign out = a & b;

endmodule