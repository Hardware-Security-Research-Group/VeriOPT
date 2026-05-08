module TopModule (
    input [3:0] x,    // Declare the input port x as a 4-bit vector
    output f          // Declare the output port f as a 1-bit signal
);

    // Corrected Boolean logic for f using the re-evaluated expression
    // Fix: Re-evaluated the Karnaugh map and derived the correct Boolean expression
    // f = (~x[3] & ~x[2] & ~x[0]) | (~x[3] & ~x[2] & x[0]) | (x[3] & x[2]) | (x[3] & ~x[2] & ~x[1]) | (x[3] & ~x[2] & x[0])
    assign f = (~x[3] & ~x[2] & ~x[0]) |  // Part of Group 1
               (~x[3] & ~x[2] & x[0]) |   // Part of Group 1
               (x[3] & x[2]) |            // Group 2
               (x[3] & ~x[2] & ~x[1]) |   // Group 3
               (x[3] & ~x[2] & x[0]);     // Group 4

endmodule