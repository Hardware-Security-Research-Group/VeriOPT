module TopModule (
    input in,    // Step 1: Declare input port 'in'
    output out   // Step 1: Declare output port 'out'
);

    // Step 2: Implement NOT gate logic
    assign out = ~in; // Invert the input 'in' and assign to output 'out'

endmodule