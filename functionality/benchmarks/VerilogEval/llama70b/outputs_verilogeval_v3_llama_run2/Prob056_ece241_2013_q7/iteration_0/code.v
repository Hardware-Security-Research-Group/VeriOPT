module TopModule(
    input  clk,
    input  j,
    input  k,
    output reg Q
);

// Step 1: Define the Module Interface
// The module interface is defined above.

// Step 2: Declare Internal Registers
reg Qold;  // Declare a reg Qold to store the previous value of Q

// Step 3: Implement the JK Flip-Flop Logic
always @(posedge clk) begin
    // Check the values of j and k to determine the next state of Q
    // Step 3a: If j = 0 and k = 0, Q = Qold (no change)
    if (j == 0 && k == 0) begin
        Q <= Qold;
    end
    // Step 3b: If j = 0 and k = 1, Q = 0 (reset)
    else if (j == 0 && k == 1) begin
        Q <= 0;
    end
    // Step 3c: If j = 1 and k = 0, Q = 1 (set)
    else if (j == 1 && k == 0) begin
        Q <= 1;
    end
    // Step 3d: If j = 1 and k = 1, Q = ~Qold (toggle)
    else if (j == 1 && k == 1) begin
        Q <= ~Qold;
    end
end

// Step 4: Update Qold on the Positive Clock Edge
always @(posedge clk) begin
    // Update Qold with the previous value of Q
    Qold <= Q;
end

// Step 5: Assign Initial Value to Qold
initial begin
    Qold = 0;  // Assign initial value 0 to Qold
end

endmodule