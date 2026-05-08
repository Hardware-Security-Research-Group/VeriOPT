// Step 1: Module Declaration
module TopModule(
    input  in1,  // Input port in1
    input  in2,  // Input port in2
    output out   // Output port out
);

// Step 2: AND Gate Implementation with Inversion
// To invert in2, we use the logical NOT operator (~)
// Then we apply the AND operation using the logical AND operator (&)
wire and_result;  // Intermediate wire to hold the AND result

// Step 3: Assignment to Output
// Assign the result of the AND operation to the output port out
assign and_result = in1 & (~in2);  // Implementing the AND gate with inversion
assign out = and_result;  // Assigning the result to the output

// Step 4: Finalizing the Module
// The module is now properly defined with the required functionality

endmodule