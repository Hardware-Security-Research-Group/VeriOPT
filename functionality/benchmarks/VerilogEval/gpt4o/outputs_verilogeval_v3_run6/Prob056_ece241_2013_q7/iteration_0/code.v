// Step 1: Declare the module with specified input and output ports.
module TopModule (
    input clk,  // Clock input
    input j,    // J input
    input k,    // K input
    output reg Q // Q output
);

// Step 2: Define an internal register to hold the state of the flip-flop.
// Q is already declared as an output reg, which serves as the internal register.

// Step 3: Implement the JK Flip-Flop Logic
// Always block triggered on the positive edge of the clock signal.
always @(posedge clk) begin
    // Implement the truth table of the JK flip-flop.
    if (j == 0 && k == 0) begin
        // If J = 0 and K = 0, retain the current state (Q = Q).
        Q <= Q;
    end else if (j == 0 && k == 1) begin
        // If J = 0 and K = 1, set Q to 0.
        Q <= 0;
    end else if (j == 1 && k == 0) begin
        // If J = 1 and K = 0, set Q to 1.
        Q <= 1;
    end else if (j == 1 && k == 1) begin
        // If J = 1 and K = 1, toggle the state of Q (Q = ~Q).
        Q <= ~Q;
    end
end

// Step 4: Connect the output
// The output Q is directly connected to the internal register Q.
// No additional assignment needed since Q is declared as an output reg.

endmodule