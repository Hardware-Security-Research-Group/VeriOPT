module TopModule (
    input in1,      // Step 1: Declare input port in1
    input in2,      // Step 1: Declare input port in2
    output out      // Step 1: Declare output port out
);

// Step 3: Logic Implementation
// Implement the AND gate with an inverted input for in2
wire not_in2;
assign not_in2 = ~in2; // Invert in2 to introduce the bubble

wire and_result;
assign and_result = in1 & not_in2; // Perform AND operation with in1 and inverted in2

// Step 4: Output Assignment
// Assign the result of the AND operation to the output out
assign out = and_result;

endmodule