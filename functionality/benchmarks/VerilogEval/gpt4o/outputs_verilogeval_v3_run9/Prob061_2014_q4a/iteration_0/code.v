module TopModule (
    input clk,  // Clock signal
    input w,    // Input from previous stage of shift register
    input R,    // Value to load
    input E,    // Enable shift
    input L,    // Load signal
    output reg Q // Output
);

// Step 2: Register Declaration
reg Q_reg; // Register to hold the current value of the output Q

// Step 3: Always Block for Sequential Logic
always @(posedge clk) begin
    // Step 4: Implement Loading and Shifting Logic
    if (L) begin
        // 4a: If Load is asserted, load R into Q_reg
        Q_reg <= R;
    end else if (E) begin
        // 4b: Else if Enable is asserted, shift w into Q_reg
        Q_reg <= w;
    end else begin
        // 4c: Otherwise, retain the current value of Q_reg
        Q_reg <= Q_reg;
    end
end

// Step 5: Output Assignment
assign Q = Q_reg; // Assign the value of Q_reg to the output Q

endmodule