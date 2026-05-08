module TopModule (
    input [3:0] x,   // Declare the module with input x (4 bits)
    output f        // Declare the output f
);

    // Corrected logic expression for f based on Karnaugh map analysis
    // f = (~x[3] & ~x[2] & ~x[1]) | 
    //     (~x[3] & ~x[2] & x[0])  |
    //     ( x[3] & x[2])          |
    //     ( x[3] & ~x[2] & ~x[0]) |
    //     ( x[3] & ~x[2] & x[1])
    
    assign f = (~x[3] & ~x[2] & ~x[1]) | 
               (~x[3] & ~x[2] & x[0])  |
               ( x[3] &  x[2])         |
               ( x[3] & ~x[2] & ~x[0]) |
               ( x[3] & ~x[2] & x[1]);

endmodule