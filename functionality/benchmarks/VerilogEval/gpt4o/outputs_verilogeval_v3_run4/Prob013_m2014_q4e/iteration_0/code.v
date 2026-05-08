module TopModule (
    input  in1,   // Step 1: Declare input port in1
    input  in2,   // Step 1: Declare input port in2
    output out    // Step 1: Declare output port out
);

// Step 2: Implement the NOR gate logic
// A NOR gate outputs 1 only when both inputs are 0.
// The NOR operation is equivalent to NOT of the OR operation.
assign out = ~(in1 | in2); // Step 3: Assign the result of the NOR operation to out

endmodule