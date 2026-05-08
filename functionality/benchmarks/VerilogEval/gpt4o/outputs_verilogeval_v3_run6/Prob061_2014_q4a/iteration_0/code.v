module TopModule(
    input  clk,  // Clock signal
    input  w,    // Input from the previous stage of the shift register
    input  R,    // Value to load
    input  E,    // Enable signal for shifting
    input  L,    // Load signal
    output reg Q // Output of this stage
);

    // Step 2: Declare a register Q_reg to store the current value of the shift register stage.
    reg Q_reg;

    // Step 3: Implement an always block triggered on the positive edge of clk.
    always @(posedge clk) begin
        // Step 4: Inside the always block, implement the conditional logic:
        
        // 4a: If L is high, load R into Q_reg.
        if (L) begin
            Q_reg <= R;
        end
        // 4b: Else if E is high, shift w into Q_reg.
        else if (E) begin
            Q_reg <= w;
        end
        // If neither L nor E is asserted, Q_reg retains its value.
    end

    // Step 5: Assign the value of Q_reg to the output Q.
    assign Q = Q_reg;

endmodule