module TopModule(
    input clk,
    input j,
    input k,
    output reg Q
);

// Step 1: Declare the module TopModule with the given interface
// The module has input ports clk, j, and k, and an output port Q.

// Step 2: Implement the JK flip-flop logic
// The module has a register to store the current state of the flip-flop (Qold).
reg Qold;

// Step 3: Update the output Q on the positive edge of the clock
// The module has an always block that is sensitive to the positive edge of the clock signal clk.
always @(posedge clk) begin
    // Step 2: Implement the JK flip-flop logic
    // The case statement checks the values of j and k to determine the next state of the flip-flop (Q).
    case ({j, k})
        2'b00: Q <= Qold;  // Qold (no change)
        2'b01: Q <= 1'b0;  // Reset
        2'b10: Q <= 1'b1;  // Set
        2'b11: Q <= ~Qold; // Toggle
    endcase
    // Update Qold for the next clock cycle
    Qold <= Q;
end

// Step 4: Handle the reset condition (if any)
// In this case, there is no explicit reset condition, so we will initialize Qold to 0.
initial Qold = 1'b0;

endmodule