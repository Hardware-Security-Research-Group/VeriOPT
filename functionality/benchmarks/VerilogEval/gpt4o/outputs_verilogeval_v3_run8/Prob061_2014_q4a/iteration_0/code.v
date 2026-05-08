module TopModule (
    input  clk,   // Clock signal
    input  w,     // Input from the previous stage of the shift register
    input  R,     // Value to load into the register
    input  E,     // Enable signal for shifting
    input  L,     // Load signal
    output reg Q  // Output of this stage
);

    // Step 2: Define the Sequential Logic
    always @(posedge clk) begin
        // Step 3: Logic for Loading and Shifting
        if (L) begin
            // Load logic: when L is asserted, load R into Q
            Q <= R;
        end else if (E) begin
            // Shift logic: when E is asserted (and L is not), load w into Q
            Q <= w;
        end
        // If neither L nor E is asserted, Q retains its previous value
    end

    // Note: Output Q is directly driven by the actions in the always block

endmodule