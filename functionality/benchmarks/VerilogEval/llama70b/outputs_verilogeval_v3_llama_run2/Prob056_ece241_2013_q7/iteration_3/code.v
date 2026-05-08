module TopModule(
    input  clk,
    input  j,
    input  k,
    output reg Q
);

// Declare a reg Qold to store the previous value of Q
reg Qold;

// Update Q based on the current values of j, k, and Qold
// Fix: Update Q on the positive edge of the clock
always @(posedge clk) begin
    // Check the values of j and k to determine the next state of Q
    if (j == 0 && k == 0) begin
        // If j = 0 and k = 0, Q = Qold (no change)
        Q <= Qold;
    end
    // If j = 0 and k = 1, Q = 0 (reset)
    else if (j == 0 && k == 1) begin
        Q <= 0;
    end
    // If j = 1 and k = 0, Q = 1 (set)
    else if (j == 1 && k == 0) begin
        Q <= 1;
    end
    // If j = 1 and k = 1, Q = ~Qold (toggle)
    else if (j == 1 && k == 1) begin
        Q <= ~Qold;
    end
end

// Update Qold with the previous value of Q
// Fix: Update Qold on the negative edge of the clock
always @(negedge clk) begin
    // Update Qold with the previous value of Q
    Qold <= Q;
end

// Initialize Q and Qold to 0
// Fix: Initialize Q and Qold to 0
initial begin
    Q = 0;  // Assign initial value 0 to Q
    Qold = 0;  // Assign initial value 0 to Qold
end

endmodule