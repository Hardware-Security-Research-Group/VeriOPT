module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Analyze the Boolean expression derived from the Karnaugh map:
    // out = (c'd'b) + (c'da') + (cd'a) + (cd'b') + (cdb) + (cda') + (c'd'b') + (cd'a')

    // Step 2: Implement the derived Boolean expression in Verilog:
    assign out = 
        (~c & ~d & b) |   // c'd'b
        (~c & ~d & ~a) |  // c'da'
        (~c & d & a) |    // cd'a
        (~c & d & ~b) |   // cd'b'
        (c & ~d & b) |    // cdb
        (c & ~d & ~a) |   // cda'
        (c & d & a) |     // c'd'b'
        (c & d & ~b);     // cd'a'

endmodule