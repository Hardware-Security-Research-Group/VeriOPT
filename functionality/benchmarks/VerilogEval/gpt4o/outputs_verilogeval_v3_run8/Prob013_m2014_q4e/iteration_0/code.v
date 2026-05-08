// Step 1: Module Declaration
module TopModule (
    input in1,  // Input port 1
    input in2,  // Input port 2
    output out  // Output port
);

// Step 2: Logic Implementation
// Implementing the NOR gate logic
// The NOR operation is defined as the negation of the OR operation
// i.e., out = ~(in1 | in2)

// Step 3: Output Assignment
assign out = ~(in1 | in2);  // Perform NOR operation and assign to output

endmodule