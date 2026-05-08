// Implementation of the TopModule connecting inputs to outputs directly

module TopModule (
    input a,    // Step 1: Declare input port 'a'
    input b,    // Step 1: Declare input port 'b'
    input c,    // Step 1: Declare input port 'c'
    output w,   // Step 1: Declare output port 'w'
    output x,   // Step 1: Declare output port 'x'
    output y,   // Step 1: Declare output port 'y'
    output z    // Step 1: Declare output port 'z'
);

    // Step 2: Use assign statements to connect inputs to outputs
    assign w = a; // Connect input 'a' to output 'w'
    assign x = b; // Connect input 'b' to output 'x'
    assign y = b; // Connect input 'b' to output 'y'
    assign z = c; // Connect input 'c' to output 'z'

endmodule