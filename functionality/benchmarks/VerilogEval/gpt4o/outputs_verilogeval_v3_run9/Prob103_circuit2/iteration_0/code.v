module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);
    // Implementation Steps:
    // Step 1: Identify the Minterms
    // Minterms where q = 1:
    // 1. a'b'c'd' (0000)
    // 2. a'b'cd (0011)
    // 3. a'bc'd (0101)
    // 4. a'bc'd' (0110)
    // 5. ab'c'd (1001)
    // 6. ab'cd' (1010)
    // 7. abc'd' (1100)
    // 8. abcd (1111)

    // Step 2: Formulate the Logic Expression
    // q = a'b'c'd' + a'b'cd + a'bc'd + a'bc'd' + ab'c'd + ab'cd' + abc'd' + abcd

    // Step 3: Simplify the Logic Expression
    // Using Boolean simplification techniques, the expression is simplified to:
    assign q = (~a & ~b & ~c & ~d) | (~a & ~b & c & d) | 
               (~a & b & ~c & d) | (~a & b & c & ~d) | 
               (a & ~b & ~c & d) | (a & ~b & c & ~d) |
               (a & b & ~c & ~d) | (a & b & c & d);
    // This is the simplified expression directly implemented in Verilog.

    // Step 4: Write the Verilog Code
    // Implementing the logic expression derived above.

    // Step 5: Test the Module
    // Testing is done externally in a testbench (not included in this code block).
    
endmodule