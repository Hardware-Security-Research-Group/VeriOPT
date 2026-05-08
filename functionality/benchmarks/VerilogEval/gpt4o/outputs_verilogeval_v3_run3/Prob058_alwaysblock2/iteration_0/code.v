module TopModule (
    input clk,       // Clock input
    input a,         // Input a
    input b,         // Input b
    output out_assign,      // Output using assign statement
    output reg out_always_comb, // Output using combinational always block
    output reg out_always_ff    // Output using clocked always block
);

    // Step 3: Implement XOR using assign statement
    assign out_assign = a ^ b;  // XOR operation using assign

    // Step 4: Implement XOR using combinational always block
    always @* begin
        out_always_comb = a ^ b;  // XOR operation inside always_comb
    end

    // Step 5: Implement XOR using clocked always block
    always @(posedge clk) begin
        out_always_ff <= a ^ b;  // XOR operation inside clocked always
    end

endmodule