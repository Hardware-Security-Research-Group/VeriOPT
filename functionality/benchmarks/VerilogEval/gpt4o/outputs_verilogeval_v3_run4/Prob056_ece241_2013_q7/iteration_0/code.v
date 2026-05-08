module TopModule (
    input  clk,  // Step 1: Declare input clock signal
    input  j,    // Step 1: Declare input J signal
    input  k,    // Step 1: Declare input K signal
    output reg Q // Step 2: Declare output Q as a register
);

// Step 3: Implement the always block triggered on the positive edge of clk
always @(posedge clk) begin
    // Step 4: Implement the JK flip-flop logic based on the truth table

    // Condition 1: If J = 0 and K = 0, Q remains unchanged
    if (j == 1'b0 && k == 1'b0) begin
        Q <= Q; // Maintain current state
    end
    // Condition 2: If J = 0 and K = 1, Q is reset to 0
    else if (j == 1'b0 && k == 1'b1) begin
        Q <= 1'b0; // Reset Q
    end
    // Condition 3: If J = 1 and K = 0, Q is set to 1
    else if (j == 1'b1 && k == 1'b0) begin
        Q <= 1'b1; // Set Q
    end
    // Condition 4: If J = 1 and K = 1, Q is toggled
    else if (j == 1'b1 && k == 1'b1) begin
        Q <= ~Q; // Toggle Q
    end
end

// Step 5: End the module
endmodule