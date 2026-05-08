// Step 1: Implement the TopModule with specified input and output ports
module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 2: Derive the logic expression from the Karnaugh map
    // We have the following minterms from the K-map: 
    // (a'b'c'd' + a'b'cd' + ab'cd' + ab'c'd' + abc'd' + abc'd + abcd)
    // Simplified expression: out = a'b' + ab

    // Step 3: Implement the derived logic using Verilog operators
    // Implementing the logic expression for 'out'
    assign out = (~a & ~b) | (a & b);

endmodule