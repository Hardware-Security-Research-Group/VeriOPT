module TopModule(
    input clk,     // Clock signal
    input w,       // Input from previous stage of the shift register
    input R,       // Value to load
    input E,       // Enable shift
    input L,       // Load signal
    output reg Q   // Output
);

// Step 2: Define Internal Register
reg Q_reg;

// Step 3: Sequential Logic for the Shift Register
always @(posedge clk) begin
    // Substep 3a: Check if the load signal L is asserted
    if (L) begin
        Q_reg <= R;  // Load the value of R into Q_reg
    end
    // Substep 3b: If L is not asserted, check if the enable signal E is asserted
    else if (E) begin
        Q_reg <= w;  // Perform the shift operation by loading the value of w into Q_reg
    end
    // Substep 3c: If neither L nor E is asserted, maintain the current state of Q_reg
    else begin
        Q_reg <= Q_reg;  // Maintain the current state
    end
end

// Step 4: Assign Output
assign Q = Q_reg;  // Assign the value of Q_reg to the output Q

endmodule