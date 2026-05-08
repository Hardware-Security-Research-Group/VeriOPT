module TopModule (
    input  clk,  // Clock signal
    input  ar,   // Asynchronous reset (active low)
    input  d,    // Data input
    output q     // Data output
);

    // Step 2: Register Declaration
    reg q_reg;  // Register to hold the output state

    // Step 3: Always Block for D Flip-Flop Logic
    // Step 4: Asynchronous Reset Logic
    // Step 5: D Flip-Flop Logic
    always @(posedge clk or negedge ar) begin
        if (!ar) begin
            // If asynchronous reset is active, set q_reg to 0
            q_reg <= 1'b0;
        end else begin
            // On the positive edge of the clock, transfer input d to q_reg
            q_reg <= d;
        end
    end

    // Step 6: Assign Output
    assign q = q_reg;  // Assign the value of q_reg to the output q

endmodule