module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Step 2: Determine SOP and POS Expressions
// Truth table for the inputs and outputs:
// Inputs:  a b c d  | Number
//          0 0 0 0  | 0
//          0 0 0 1  | 1
//          0 0 1 0  | 2  -> Output: 1
//          0 1 1 1  | 7  -> Output: 1
//          1 1 1 1  | 15 -> Output: 1

// SOP (Sum-of-Products) form: minterms for 2, 7, 15
// Minterm expressions:
// 2:  a'b'cd'
// 7:  a'bcd
// 15: abcd

// Step 4: Implement the SOP Logic
assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                 (~a & b & c & d)  |  // Minterm for 7
                 (a & b & c & d);     // Minterm for 15

// POS (Product-of-Sums) form: maxterms for 0, 1, 4, 5, 6, 9, 10, 13, 14
// Maxterm expressions for 0, 1, 4, 5, 6, 9, 10, 13, 14
// 0: (a + b + c + d)
// 1: (a + b + c + ~d)
// 4: (a + ~b + c + d)
// 5: (a + ~b + c + ~d)
// 6: (a + ~b + ~c + d)
// 9: (~a + b + c + ~d)
// 10: (~a + b + ~c + d)
// 13: (~a + ~b + c + ~d)
// 14: (~a + ~b + ~c + d)

// Step 5: Implement the POS Logic
assign out_pos = (a | b | c | d) &    // Maxterm for 0
                 (a | b | c | ~d) &   // Maxterm for 1
                 (a | ~b | c | d) &   // Maxterm for 4
                 (a | ~b | c | ~d) &  // Maxterm for 5
                 (a | ~b | ~c | d) &  // Maxterm for 6
                 (~a | b | c | ~d) &  // Maxterm for 9
                 (~a | b | ~c | d) &  // Maxterm for 10
                 (~a | ~b | c | ~d) & // Maxterm for 13
                 (~a | ~b | ~c | d);  // Maxterm for 14

endmodule