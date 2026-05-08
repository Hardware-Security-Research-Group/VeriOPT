module TopModule (
    input clk,  // Clock input
    input w,    // Input from the previous stage
    input R,    // Value to load
    input E,    // Enable shift
    input L,    // Load signal
    output reg Q // Output
);

    // Internal Register Declaration
    reg Q_reg; // Register to hold the value of Q

    // Always Block for Sequential Logic
    always @(posedge clk) begin
        // Step 4: Loading and Shifting Logic
        if (L) begin
            // Load Logic: Load the value of R into the register if L is asserted
            Q_reg <= R;
        end else if (E) begin
            // Shift Logic: Shift the value of w into the register if E is asserted
            Q_reg <= w;
        end
    end

    // Step 5: Output Assignment
    // Assign the value of the internal register to the output Q
    assign Q = Q_reg;

endmodule