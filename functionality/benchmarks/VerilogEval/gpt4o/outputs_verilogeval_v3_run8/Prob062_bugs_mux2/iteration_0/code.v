module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out  // Step 2: Update the output declaration to 8-bit vector
);

    // Step 4: Implement the correct logic using conditional operator
    assign out = sel ? b : a;  // Correctly select between a and b based on sel

endmodule