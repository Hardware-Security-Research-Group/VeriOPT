module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Fix: Corrected SOP Expression
    // Minimal SOP form derived from Karnaugh map for 2, 7, 15.
    // Logic-1 for input combinations 2, 7, and 15.
    assign out_sop = 
        (!a && !b && c && !d) ||  // Corresponds to binary 2 (0010)
        (!a && b && c && d)   ||  // Corresponds to binary 7 (0111)
        (a && b && c && d);       // Corresponds to binary 15 (1111)

    // Fix: Corrected POS Expression
    // Minimal POS form derived from Karnaugh map for 0, 1, 4, 5, 6, 9, 10, 13, 14.
    // Logic-0 for input combinations 0, 1, 4, 5, 6, 9, 10, 13, and 14.
    assign out_pos = 
        (a || b || !c || d)   &&  // Corresponds to conditions for 0, 1, 4, 5, 6, 9, 10, 13, 14
        (a || !b || !c || d)  &&
        (!a || b || !c || d)  &&
        (!a || !b || c || !d) &&
        (!a || !b || !c || d);

endmodule