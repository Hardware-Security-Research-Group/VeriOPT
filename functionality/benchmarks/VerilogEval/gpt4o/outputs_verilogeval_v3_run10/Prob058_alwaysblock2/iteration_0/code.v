module TopModule (
    input clk,        // Clock input
    input a,          // Input a
    input b,          // Input b
    output out_assign,        // Output for assign statement XOR
    output reg out_always_comb, // Output for always_comb block XOR
    output reg out_always_ff   // Output for always_ff block XOR
);

    // Step 3: Implement XOR using assign statement
    assign out_assign = a ^ b; // Compute XOR and assign to out_assign

    // Step 4: Implement XOR using combinational always block
    always @(*) begin
        out_always_comb = a ^ b; // Compute XOR and assign to out_always_comb
    end

    // Step 5: Implement XOR using clocked always block
    always @(posedge clk) begin
        out_always_ff <= a ^ b; // Compute XOR and assign to out_always_ff with clocked delay
    end

endmodule