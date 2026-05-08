module TopModule (
    input [3:0] x,    // Step 3: Declare the input port x as a 4-bit vector
    output f          // Step 3: Declare the output port f as a 1-bit signal
);

    // Corrected Boolean logic for f using the re-evaluated expression
    // Fix: Re-evaluated the Karnaugh map and derived the correct Boolean expression
    // f = (~x[3] & ~x[2] & (x[0] | ~x[1])) | (x[3] & x[2]) | (x[3] & ~x[2] & (x[1] | x[0]))
    assign f = (~x[3] & ~x[2] & (x[0] | ~x[1])) |  // Group covering (00, 00) and (00, 10)
               (x[3] & x[2]) |                    // Group covering (11, 00), (11, 01), (11, 11)
               (x[3] & ~x[2] & (x[1] | x[0]));    // Group covering (10, 00), (10, 01), and (10, 10)

endmodule