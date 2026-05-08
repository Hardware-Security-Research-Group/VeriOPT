module TopModule(
    input  clk,
    input  j,
    input  k,
    output reg Q
);

// Declare a reg Qold to store the previous value of Q
reg Qold;

// Implement the JK flip-flop logic
always @(posedge clk) begin
    // Check the values of j and k to determine the next state of Q
    // Fix: Use Qold instead of Q to store the previous value of Q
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
always @(posedge clk) begin
    Qold <= Q;
end

// Initialize Q and Qold to 0
initial begin
    // Fix: Initialize Q to 0
    Q = 0;
    // Fix: Initialize Qold to 0
    Qold = 0;
end

endmodule