module TopModule(
    input clk,
    input j,
    input k,
    output reg Q
);

// Step 1: Declare the module and its ports
// Module name: TopModule
// Input ports: clk, j, and k
// Output port: Q

// Step 2: Determine the logic for the JK flip-flop
// The JK flip-flop has four possible input combinations: (J, K) = (0, 0), (0, 1), (1, 0), and (1, 1)
// For each combination, determine the output Q based on the truth table

// Step 3: Implement the JK flip-flop logic using Verilog
always @(posedge clk) begin
    // Step 3: Update the output Q based on the input combination (j, k)
    if (j == 0 && k == 0) begin
        // (0, 0): Q = Qold (no change)
        Q <= Q;
    end else if (j == 0 && k == 1) begin
        // (0, 1): Q = 0
        Q <= 0;
    end else if (j == 1 && k == 0) begin
        // (1, 0): Q = 1
        Q <= 1;
    end else if (j == 1 && k == 1) begin
        // (1, 1): Q = ~Qold (toggle)
        Q <= ~Q;
    end
end

// Step 4: Handle the clock edge and reset condition
// Since we're using an always @(posedge clk) block, the output Q will only update on the positive edge of the clock signal
// We don't need to explicitly handle the reset condition, as the output Q will be initialized to 0 by default

// Initialize the output Q to 0
initial begin
    Q <= 0;
end

endmodule