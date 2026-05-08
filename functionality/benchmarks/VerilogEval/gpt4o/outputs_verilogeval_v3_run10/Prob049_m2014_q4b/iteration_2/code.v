module TopModule (
    input  clk,  // Clock signal
    input  ar,   // Asynchronous reset (active low)
    input  d,    // Data input
    output q     // Data output
);

    // Register Declaration
    reg q_reg;  // Register to hold the output state

    // Always Block for D Flip-Flop Logic
    always @(posedge clk or negedge ar) begin
        if (!ar) begin
            // Fix: Ensure q_reg is set to 0 immediately on reset
            q_reg <= 1'b0;
        end else begin
            // On the positive edge of the clock, transfer input d to q_reg
            q_reg <= d;
        end
    end

    // Assign Output
    assign q = q_reg;  // Assign the value of q_reg to the output q

endmodule