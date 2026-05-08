module TopModule (
    input [3:0] x,     // Step 1b: Define the input port x with 4 bits, representing x[4:1]
    output f           // Step 1c: Define the output port f, which is a 1-bit signal
);

    // Step 3b: Translate the minterms into a logical expression
    // f = (x[3] & x[4]) | (x[3] & ~x[1] & ~x[2]) | (~x[3] & x[4] & x[1] & ~x[2])
    assign f = (x[3] & x[4]) | 
               (x[3] & ~x[1] & ~x[2]) | 
               (~x[3] & x[4] & x[1] & ~x[2]);

endmodule