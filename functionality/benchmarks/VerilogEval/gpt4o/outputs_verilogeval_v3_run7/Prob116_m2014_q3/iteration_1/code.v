module TopModule (
    input [3:0] x,     // 4-bit input x
    output f           // 1-bit output f
);

    // Fix: Corrected logical expression derived from the Karnaugh map
    // Previous incorrect logic was:
    // assign f = (x[3] & x[4]) | (x[3] & ~x[1] & ~x[2]) | (~x[3] & x[4] & x[1] & ~x[2]);
    // Corrected logic is:
    assign f = (x[3] & x[4]) | 
               (x[3] & x[1] & x[2]) | 
               (~x[3] & x[4] & x[1]); // Implementing the correct logic based on updated Karnaugh map analysis

endmodule