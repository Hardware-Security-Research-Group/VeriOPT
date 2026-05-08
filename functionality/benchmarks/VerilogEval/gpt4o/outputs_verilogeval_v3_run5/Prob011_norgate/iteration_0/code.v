module TopModule(
    input a,     // Step 1a: Declare input port 'a'
    input b,     // Step 1a: Declare input port 'b'
    output out   // Step 1a: Declare output port 'out'
);

// Step 2a: Implement the NOR gate logic
assign out = ~(a | b); // 'out' is the NOR of 'a' and 'b'

endmodule