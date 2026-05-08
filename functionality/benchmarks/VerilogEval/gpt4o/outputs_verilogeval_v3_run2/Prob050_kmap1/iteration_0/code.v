module TopModule (
    input a,     // Step 2: Declare input port 'a'
    input b,     // Step 2: Declare input port 'b'
    input c,     // Step 2: Declare input port 'c'
    output out   // Step 2: Declare output port 'out'
);

    // Step 3: Implement the logic expression derived from the Karnaugh map
    // The logic expression is out = a + b, meaning out is true if either a or b is true
    assign out = a | b;

endmodule // Step 4: End of the module definition