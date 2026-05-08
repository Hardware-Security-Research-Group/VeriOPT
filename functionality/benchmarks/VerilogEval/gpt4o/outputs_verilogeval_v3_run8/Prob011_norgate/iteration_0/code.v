module TopModule (
    input a,    // Step 2: Declare input 'a'
    input b,    // Step 2: Declare input 'b'
    output out  // Step 2: Declare output 'out'
);

// Step 3: Implement NOR gate logic
// Perform NOR operation on inputs 'a' and 'b' and assign result to 'out'
assign out = ~(a | b);  // NOR operation

endmodule