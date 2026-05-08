module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Fix: Corrected logic expression based on re-evaluation of Karnaugh map
    // Implementing the correct logic to match the Karnaugh map specifications
    // The expression includes all the minterms where the output is 1.

    assign out = (~c & ~d & (~a | ~b)) // Handles cases where cd = 00
               | (~c & d & ~a)        // Handles cases where cd = 01 and ab = 00
               | (c & ~d & ~a)        // Handles cases where cd = 10 and ab = 00
               | (c & d);             // Handles cases where cd = 11

endmodule