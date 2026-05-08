// Step 1: Module Declaration
// Define the module with the name 'TopModule' and specify input and output ports
module TopModule (
    input a,    // Input port a
    input b,    // Input port b
    output out  // Output port out
);

// Step 2: Logic Implementation
// Implement the NOR gate logic
// Use the NOR operator (~|) to perform NOR operation on inputs 'a' and 'b'
assign out = ~(a | b);  // Step 3: Output Assignment

endmodule