module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Fix: Correcting the SOP Expression
    // Ensure it covers only inputs 2, 7, and 15.
    // out_sop = (!a && !b && c && !d) || (!a && b && c && d) || (a && b && c && d)
    assign out_sop = 
        (!a && !b && c && !d) ||  // Corresponds to binary 2 (0010)
        (!a && b && c && d)   ||  // Corresponds to binary 7 (0111)
        (a && b && c && d);       // Corresponds to binary 15 (1111)

    // Fix: Correcting the POS Expression
    // Ensure it covers only inputs 0, 1, 4, 5, 6, 9, 10, 13, 14.
    // Implementing the correct product of sums logic
    assign out_pos = 
        (a || b || c || d)    &&  // Corresponds to binary 0 (0000)
        (a || b || c || !d)   &&  // Corresponds to binary 1 (0001)
        (a || !b || c || d)   &&  // Corresponds to binary 4 (0100)
        (a || !b || c || !d)  &&  // Corresponds to binary 5 (0101)
        (a || !b || !c || d)  &&  // Corresponds to binary 6 (0110)
        (!a || b || c || !d)  &&  // Corresponds to binary 9 (1001)
        (!a || b || !c || d)  &&  // Corresponds to binary 10 (1010)
        (!a || !b || c || !d) &&  // Corresponds to binary 13 (1101)
        (!a || !b || !c || d);    // Corresponds to binary 14 (1110)

endmodule