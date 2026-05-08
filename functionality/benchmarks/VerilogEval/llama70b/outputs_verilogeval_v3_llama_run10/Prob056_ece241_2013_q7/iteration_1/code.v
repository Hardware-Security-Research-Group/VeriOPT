module TopModule(
    input clk,
    input j,
    input k,
    output reg Q
);

// Declare a register to store the current state of the flip-flop (Qold)
reg Qold;

// Implement the JK flip-flop logic and update the output Q on the positive edge of the clock
always @(posedge clk) begin
    // Check if Qold is uninitialized (i.e., it has an unknown value)
    if (Qold == 1'bx) begin
        // If Qold is uninitialized, set its initial value to 0
        Qold = 1'b0;
        // Set the initial value of Q to 0
        Q = 1'b0;
    end else begin
        // Implement the JK flip-flop logic
        case ({j, k})
            2'b00: Q <= Qold;  // Qold (no change)
            2'b01: Q <= 1'b0;  // Reset
            2'b10: Q <= 1'b1;  // Set
            2'b11: Q <= ~Qold; // Toggle
        endcase
        // Update Qold for the next clock cycle
        Qold <= Q;
    end
end

endmodule