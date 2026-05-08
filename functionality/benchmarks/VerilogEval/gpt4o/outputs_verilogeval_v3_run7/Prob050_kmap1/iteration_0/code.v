module TopModule (
    input a,    // Step 1: Declare input port 'a'
    input b,    // Step 1: Declare input port 'b'
    input c,    // Step 1: Declare input port 'c'
    output out  // Step 1: Declare output port 'out'
);

    // Step 2: Implement the Boolean expression based on the Karnaugh map analysis
    // The expression derived is: out = a | (b & ~c & ~a)
    assign out = a | (b & ~c & ~a);

    // Step 3: The result of the expression is directly connected to 'out'
    // This step is inherently handled by the assign statement above

endmodule