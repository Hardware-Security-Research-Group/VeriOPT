module TopModule(
    input wire clk,      // Clock signal
    input wire a,        // Input signal a
    input wire b,        // Input signal b
    output wire out_assign,      // Output using assign statement
    output wire out_always_comb, // Output using combinational always block
    output wire out_always_ff    // Output using clocked always block
);

    // Step 2: XOR using assign statement
    // Implementing XOR operation using an assign statement
    assign out_assign = a ^ b;

    // Step 3: XOR using combinational always block
    reg out_comb; // Register to store result of combinational XOR

    // Combinational always block to evaluate XOR operation
    always @* begin
        out_comb = a ^ b;
    end

    // Connect the combinational logic output to the module output
    assign out_always_comb = out_comb;

    // Step 4: XOR using clocked always block
    reg out_ff; // Register to store result of clocked XOR

    // Clocked always block to evaluate XOR operation on posedge of clk
    always @(posedge clk) begin
        out_ff <= a ^ b;
    end

    // Connect the clocked logic output to the module output
    assign out_always_ff = out_ff;

endmodule