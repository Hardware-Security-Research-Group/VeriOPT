module TopModule (
    input  clk,   // Clock signal
    input  ar,    // Asynchronous reset (active low)
    input  d,     // Data input
    output reg q  // Data output
);

// Step 1: Module Declaration
// The module is declared as 'TopModule' with inputs: clk, ar, d and output: q

// Step 2: Register Declaration
// Declare a register 'q' to hold the state of the D flip-flop (already declared as output reg)

// Step 3: Always Block for D Flip-Flop Logic
always @(posedge clk or negedge ar) begin
    // Step 3a: Check if asynchronous reset 'ar' is active (low)
    if (!ar) begin
        q <= 1'b0; // Reset q to 0
    end else begin
        // Step 3b: On positive edge of clk, assign input 'd' to 'q'
        q <= d;
    end
end

// Step 4: Output Assignment
// The output q is directly driven by the register 'q' in this module

endmodule