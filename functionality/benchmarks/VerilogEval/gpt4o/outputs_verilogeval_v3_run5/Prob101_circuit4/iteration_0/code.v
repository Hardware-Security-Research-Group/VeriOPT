module TopModule (
    input a,  // Input a
    input b,  // Input b
    input c,  // Input c
    input d,  // Input d
    output q  // Output q
);

    // Step 2: Implement the logic for q
    // q is assigned the result of the logical OR operation between b and c
    assign q = b | c; // q is 1 if either b or c is 1

endmodule