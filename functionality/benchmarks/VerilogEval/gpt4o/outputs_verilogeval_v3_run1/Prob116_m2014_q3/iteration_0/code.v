module TopModule(
    input [3:0] x,  // 4-bit input
    output f        // 1-bit output
);

    // Implementation Steps:
    
    // Step 1: Analyze the Karnaugh Map and extract minterms
    // Minterms where f is 1: (11, 00), (11, 01), (10, 00), (10, 01), (01, 11)

    // Step 2: Simplify the Boolean expression
    // Simplified expression: f = (x[3] & ~x[1]) | (x[3] & x[2]) | (x[4] & x[2] & x[1])

    // Step 3: Implement the logic using Verilog
    // Using combinational logic to implement the simplified expression
    assign f = (x[3] & ~x[1]) | (x[3] & x[2]) | (x[4] & x[2] & x[1]);

endmodule