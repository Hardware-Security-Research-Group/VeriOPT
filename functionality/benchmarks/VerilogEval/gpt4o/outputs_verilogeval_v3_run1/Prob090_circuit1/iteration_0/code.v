module TopModule(
    input a,    // Step 1: Declare input port 'a'
    input b,    // Step 1: Declare input port 'b'
    output q    // Step 1: Declare output port 'q'
);

// Step 2: Implement AND gate logic
// The output 'q' should be 1 only when both 'a' and 'b' are 1
assign q = a & b; // Step 3: Assign the result of 'a AND b' to output 'q'

endmodule