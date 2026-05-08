// Step 1: Define the module TopModule with input and output ports
module TopModule(
    input  a,  // Input port a
    input  b,  // Input port b
    input  c,  // Input port c
    output out  // Output port out
);

    // Step 2: Analyze the Karnaugh map and identify the logic function
    // The output is 1 when: 
    // a = 1 or (b = 1 and c = 1) or (b = 1 and c = 0)
    assign out = (a) || (b && c) || (b && ~c);

    // No additional steps are required for this implementation

endmodule