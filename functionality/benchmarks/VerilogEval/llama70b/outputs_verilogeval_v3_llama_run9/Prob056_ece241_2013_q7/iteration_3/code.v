module TopModule(
    input clk,
    input rst_n, // added reset signal
    input j,
    input k,
    output reg Q
);

// Step 1: Declare the module TopModule with the given interface
// 1a: Declare the module TopModule (already done)
// 1b: Declare the input ports: clk, j, k, rst_n (already done)
// 1c: Declare the output port: Q (already done)

// Step 2: Define the internal signals and registers
// 2a: Define a reg Qold to store the previous value of Q
reg Qold = 0; // Initialize Qold to 0 // Fix 1: Initialize Qold to 0

// Step 3: Implement the JK flip-flop logic
// 3a: Implement the JK flip-flop logic using a case statement
// 3b: Update Q based on the values of j and k
always @(posedge clk or negedge rst_n) begin
    // Fix 2: Use the reset signal to initialize Qold and Q
    if (!rst_n) begin
        Q <= 0; // Initialize Q to 0 on reset
        Qold <= 0; // Initialize Qold to 0 on reset
    end else begin
        // Update Q based on the values of j and k
        if (j == 0 && k == 0) begin
            // Qold remains the same
            Q <= Qold; // No change
        end else if (j == 0 && k == 1) begin
            // Q is reset to 0
            Q <= 0; // Reset Q
        end else if (j == 1 && k == 0) begin
            // Q is set to 1
            Q <= 1; // Set Q
        end else if (j == 1 && k == 1) begin
            // Q is toggled
            Q <= ~Qold; // Toggle Q // Fix 3: Implement the case when j and k are both 1
        end
        // Update Qold after the value of Q is updated
        Qold <= Q; // Update Qold // Fix 4: Update Qold after the value of Q is updated
    end
end

endmodule