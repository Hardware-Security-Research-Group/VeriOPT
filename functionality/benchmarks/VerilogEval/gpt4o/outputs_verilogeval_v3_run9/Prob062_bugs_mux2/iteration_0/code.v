module TopModule (
    input        sel,     // Step 1: Input to select which data input to pass to output
    input  [7:0] a,       // Step 1: 8-bit input 'a'
    input  [7:0] b,       // Step 1: 8-bit input 'b'
    output [7:0] out      // Step 2: Corrected the data type of 'out' to be an 8-bit vector
);

    // Step 3: Implement the multiplexer logic using the conditional operator
    // The 'sel' signal determines whether 'a' or 'b' is assigned to 'out'.
    // If 'sel' is 1, 'b' is selected; otherwise, 'a' is selected.
    assign out = sel ? b : a;

endmodule