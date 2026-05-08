module TopModule (
    input  clk,
    input  a,
    input  b,
    output out_assign,
    output reg out_always_comb,
    output reg out_always_ff
);

    // Step 3: Implement XOR using an assign statement
    // Use 'assign' to directly assign the result of XOR to out_assign
    assign out_assign = a ^ b;

    // Step 4: Implement XOR using a combinational always block
    // Declare a combinational always block for out_always_comb
    always @(*) begin
        // Perform XOR operation and assign to out_always_comb
        out_always_comb = a ^ b;
    end

    // Step 5: Implement XOR using a clocked always block
    // Declare a clocked always block for out_always_ff
    always @(posedge clk) begin
        // Perform XOR operation and assign to out_always_ff with flip-flop delay
        out_always_ff <= a ^ b;
    end

endmodule