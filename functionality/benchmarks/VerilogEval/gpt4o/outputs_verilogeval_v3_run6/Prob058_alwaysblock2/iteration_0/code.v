module TopModule (
    input wire clk,  // Input clock signal
    input wire a,    // Input signal a
    input wire b,    // Input signal b
    output wire out_assign,       // Output for XOR using assign statement
    output reg out_always_comb,   // Output for XOR using combinational always block
    output reg out_always_ff      // Output for XOR using clocked always block
);

    // Step 2: Implement XOR using an Assign Statement
    // XOR of inputs a and b is assigned to out_assign
    assign out_assign = a ^ b;

    // Step 3: Implement XOR using a Combinational Always Block
    // Combinational logic to compute XOR of a and b
    always @(*) begin
        out_always_comb = a ^ b;
    end

    // Step 4: Implement XOR using a Clocked Always Block
    // Sequential logic, XOR of a and b stored in out_always_ff on clock edge
    always @(posedge clk) begin
        out_always_ff <= a ^ b;
    end

endmodule