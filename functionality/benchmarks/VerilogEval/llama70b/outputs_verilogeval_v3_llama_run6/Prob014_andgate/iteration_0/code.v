module TopModule(
    input a,  // Step 1.1: Declare input port a
    input b,  // Step 1.2: Declare input port b
    output out // Step 1.2: Declare output port out
);

// Step 2.1: Use the logical AND operator to combine the input signals a and b
// Step 2.2: Assign the result of the AND operation to the output port out
assign out = a & b; // Implement the 2-input AND gate

endmodule