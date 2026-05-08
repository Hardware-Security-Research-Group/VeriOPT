module TopModule (
    input        sel,     // Input to select which data input to pass to output
    input  [7:0] a,       // 8-bit input 'a'
    input  [7:0] b,       // 8-bit input 'b'
    output [7:0] out      // Output corrected to be an 8-bit vector
);

    // Implement the multiplexer logic using the conditional operator
    // The 'sel' signal determines whether 'a' or 'b' is assigned to 'out'.
    // If 'sel' is 1, 'b' is selected; otherwise, 'a' is selected.
    assign out = sel ? b : a; // Ensure correct assignment based on sel

endmodule