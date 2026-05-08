module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 3: Implement the Logic using the simplified Boolean expression
    // Derived from the Karnaugh map, the output can be expressed in Sum of Products form:
    // out = (a & ~b & ~c & d') | (a' & b & ~c & d') | (a & b' & c & d') | (a' & b' & c & d) | 
    //       (a & b & c' & d) | (a' & b & c' & d) | (a' & b' & ~c & d') | (a & ~b & c' & d')
    
    // The above expression can be directly used to assign the output.
    assign out = (a & ~b & ~c & ~d) | (~a & b & ~c & ~d) | (a & ~b & c & ~d) | 
                 (~a & ~b & c & d) | (a & b & ~c & d) | (~a & b & ~c & d) |
                 (~a & ~b & ~c & d) | (a & ~b & c & d);

endmodule