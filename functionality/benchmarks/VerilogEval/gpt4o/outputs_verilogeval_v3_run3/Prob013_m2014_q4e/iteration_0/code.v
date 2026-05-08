// Step 1: Declare the module named 'TopModule'
module TopModule (
    input in1,  // Step 1: Define input port 'in1'
    input in2,  // Step 1: Define input port 'in2'
    output out  // Step 1: Define output port 'out'
);

// Step 2: Implement the NOR gate logic
// The NOR operation will be performed on inputs 'in1' and 'in2'
// The result of the NOR operation is assigned to 'out'
assign out = ~(in1 | in2);

endmodule