module TopModule(
    input clk,
    input j,
    input k,
    output reg Q
);

// Step 1: Declare the module TopModule with the given interface
// 1a: Declare the module TopModule (already done)
// 1b: Declare the input ports: clk, j, k (already done)
// 1c: Declare the output port: Q (already done)

// Step 2: Define the internal signals and registers
// 2a: Define a reg Qold to store the previous value of Q
reg Qold;

// Step 3: Implement the JK flip-flop logic
// 3a: Implement the JK flip-flop logic using a case statement
// 3b: Update Q based on the values of j and k
always @(posedge clk) begin
    // Update Q based on the values of j and k
    if (j == 0 && k == 0) begin
        // Qold remains the same
        Q <= Qold;
    end else if (j == 0 && k == 1) begin
        // Q is reset to 0
        Q <= 0;
    end else if (j == 1 && k == 0) begin
        // Q is set to 1
        Q <= 1;
    end else if (j == 1 && k == 1) begin
        // Q is toggled
        Q <= ~Qold;
    end
end

// Step 4: Update Qold on the positive edge of the clock
// 4a: Update Qold on the positive edge of the clock
always @(posedge clk) begin
    // Update Qold with the current value of Q
    Qold <= Q;
end

// Step 5: Assign the output Q
// 5a: Assign the output Q (already done)

endmodule