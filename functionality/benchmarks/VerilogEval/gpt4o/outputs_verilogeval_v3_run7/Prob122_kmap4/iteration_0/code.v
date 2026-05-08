module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

// Step 2: Implement the Logical Expression for the Karnaugh Map
// out = (!a & b & !c & !d) | (!a & !b & !c & d) | (!a & b & c & !d) | (!a & !b & c & d) |
//       (a & !b & !c & !d) | (a & b & !c & d) | (a & !b & c & !d)

assign out = 
    (!a & b & !c & !d) |  // Minterm m1
    (!a & !b & !c & d) |  // Minterm m2
    (!a & b & c & !d) |   // Minterm m5
    (!a & !b & c & d) |   // Minterm m6
    (a & !b & !c & !d) |  // Minterm m8
    (a & b & !c & d) |    // Minterm m10
    (a & !b & c & !d);    // Minterm m13

endmodule