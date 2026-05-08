module TopModule (
    input in1,     // Step 1: Declare input port in1
    input in2,     // Step 1: Declare input port in2
    output out     // Step 1: Declare output port out
);

// Step 2: Implement the NOR gate logic
// The NOR operation is performed by negating the OR of in1 and in2
assign out = ~(in1 | in2);

endmodule // Step 3: End the module