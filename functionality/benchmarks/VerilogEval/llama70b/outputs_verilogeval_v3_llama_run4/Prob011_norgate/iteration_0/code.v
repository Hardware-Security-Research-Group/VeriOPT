// Step 1: Declare the module name and ports
module TopModule (
    // Step 2: Declare input port a
    input a,  
    // Step 2: Declare input port b
    input b,  
    // Step 3: Declare output port out
    output out  
);

// Step 4: Implement the NOR gate logic
// The output "out" should be 1 only when both inputs "a" and "b" are 0
// Step 5: Assign the output out based on the inputs a and b
// Step 5a: Use the assign statement and logical operators to implement the NOR gate
assign out = ~(a | b);  // Using the logical NOT operator (~) and the logical OR operator (|)

endmodule