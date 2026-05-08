// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input  clk, // clock signal
    input  j,  // J input
    input  k,  // K input
    output reg Q // Q output
);

// Step 2: Determine the logic for the JK flip-flop
// The JK flip-flop has four possible combinations of inputs: (J, K) = (0, 0), (0, 1), (1, 0), and (1, 1)
// For each combination, determine the next state of the flip-flop (Q) based on the given truth table

// Step 3: Implement the JK flip-flop logic using Verilog
// Use an always block to describe the combinational logic of the JK flip-flop
always @(posedge clk) begin
    // If (J, K) = (0, 0), Q = Qold (no change)
    // If (J, K) = (0, 1), Q = 0 (reset)
    // If (J, K) = (1, 0), Q = 1 (set)
    // If (J, K) = (1, 1), Q = ~Qold (toggle)
    if (!j && !k) begin
        // no change
    end else if (!j && k) begin
        Q <= 1'b0; // reset
    end else if (j && !k) begin
        Q <= 1'b1; // set
    end else if (j && k) begin
        Q <= ~Q; // toggle
    end
end

// Step 4: Assign the output Q to the reg variable
// Use a continuous assignment statement to assign the output Q to the reg variable
// No need for this step as Q is already a reg variable

// Initialize Q to avoid latch
initial Q = 1'b0;

endmodule