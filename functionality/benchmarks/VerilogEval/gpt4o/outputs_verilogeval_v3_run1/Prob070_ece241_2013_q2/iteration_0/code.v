module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Step 1: Create Minterms for SOP
// Minterms for logic-1 conditions:
// 2 (0010): ~a & ~b & c & ~d
// 7 (0111): ~a & b & c & d
// 15 (1111): a & b & c & d

// Step 2: Derive SOP Expression
assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                 (~a & b & c & d) |    // Minterm for 7
                 (a & b & c & d);      // Minterm for 15

// Step 3: Create Maxterms for POS
// Maxterms for logic-0 conditions:
// 0 (0000): a | b | c | d
// 1 (0001): a | b | c | ~d
// 4 (0100): a | ~b | c | d
// 5 (0101): a | ~b | c | ~d
// 6 (0110): a | ~b | ~c | d
// 9 (1001): ~a | b | c | ~d
// 10 (1010): ~a | b | ~c | d
// 13 (1101): ~a | ~b | c | ~d
// 14 (1110): ~a | ~b | ~c | d

// Step 4: Derive POS Expression
assign out_pos = (a | b | c | d) &     // Maxterm for 0
                 (a | b | c | ~d) &    // Maxterm for 1
                 (a | ~b | c | d) &    // Maxterm for 4
                 (a | ~b | c | ~d) &   // Maxterm for 5
                 (a | ~b | ~c | d) &   // Maxterm for 6
                 (~a | b | c | ~d) &   // Maxterm for 9
                 (~a | b | ~c | d) &   // Maxterm for 10
                 (~a | ~b | c | ~d) &  // Maxterm for 13
                 (~a | ~b | ~c | d);   // Maxterm for 14

endmodule