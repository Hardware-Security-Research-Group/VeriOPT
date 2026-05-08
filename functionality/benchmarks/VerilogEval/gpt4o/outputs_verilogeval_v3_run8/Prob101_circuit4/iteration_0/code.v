module TopModule(
    input  a,  // Input a (not used in logic)
    input  b,  // Input b
    input  c,  // Input c
    input  d,  // Input d (not used in logic)
    output q   // Output q
);

    // Implementation Step 1: Logic Derivation
    // q = b | c
    
    // Implementation Step 2: Combinational Logic Implementation
    // Assigning the derived logic to output q
    assign q = b | c;

endmodule