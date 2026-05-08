// Step 1a: Define the module name as TopModule
module TopModule(
    // Step 1b: Specify the input port in1
    input  in1,  
    // Step 1c: Specify the input port in2
    input  in2,  
    // Step 1d: Specify the output port out
    output out    
);

// Step 2a: Invert the input in2 to implement the bubble
// This step is necessary to implement the required logic circuit
wire inverted_in2 = ~in2;  // Invert in2, implementing the bubble on the in2 input

// Step 2b: Use the AND operator (&) to combine the input in1 and the inverted in2
// This step implements the AND gate with one input inverted
// Step 3a: Assign the result to the output port out
// This step assigns the result of the AND operation to the output port out
assign out = in1 & inverted_in2;  // Implement the AND gate with inverted input and assign to out

// No need for an always block as this is a combinational circuit
// The assign statement directly implements the required logic, so no further steps are needed

endmodule