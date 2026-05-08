module TopModule(
    input in1,  // Step 1b: Declare input port in1
    input in2,  // Step 1b: Declare input port in2
    output out  // Step 1b: Declare output port out
);

// Step 2a: Implement the NOR gate logic
// Step 2b: Assign the result of NOR operation to output 'out'
assign out = ~(in1 | in2);  // NOR operation: out is 1 if both in1 and in2 are 0

endmodule