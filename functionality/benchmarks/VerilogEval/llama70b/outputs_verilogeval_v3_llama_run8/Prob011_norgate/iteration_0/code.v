// Step 1: Module Declaration
// Step 1a: Define the input ports a and b
// Step 1b: Define the output port out
module TopModule(
    input a,  // Input port a
    input b,  // Input port b
    output out // Output port out
);

// Step 2: NOR Gate Logic
// Step 2a: Implement the NOR gate logic using a logical expression
// Step 2b: Assign the result of the NOR operation to the output port out
// Step 3: Implementation
// Step 3a: Use the assign statement to implement the NOR gate logic
// Step 3b: Ensure the module is named TopModule and has the correct input and output ports
assign out = ~(a | b); // Implement the NOR operation using the ~ and | operators

endmodule