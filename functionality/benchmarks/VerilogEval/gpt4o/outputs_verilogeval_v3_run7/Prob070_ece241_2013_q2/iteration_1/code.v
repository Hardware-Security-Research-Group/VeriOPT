module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Fix: Correcting the SOP Expression
    // Re-evaluate and ensure minimal form for SOP logic.
    // Logic-1 for input combinations 2, 7, 15.
    assign out_sop = 
        (!a && !b && c && !d) ||  // Corresponds to 2 (0010)
        (!a && b && c && d)   ||  // Corresponds to 7 (0111)
        (a && b && c && d);       // Corresponds to 15 (1111)

    // Fix: Correcting the POS Expression
    // Re-evaluate and ensure minimal form for POS logic.
    // Logic-0 for input combinations 0, 1, 4, 5, 6, 9, 10, 13, 14.
    assign out_pos = 
        (a || b || !c || d)   &&  // Matches against conditions for 0, 1, 4, 5, 6, 9, 10, 13, 14
        (a || !b || !c || d)  &&
        (!a || b || !c || d)  &&
        (!a || !b || c || !d) &&
        (!a || !b || !c || d);

endmodule