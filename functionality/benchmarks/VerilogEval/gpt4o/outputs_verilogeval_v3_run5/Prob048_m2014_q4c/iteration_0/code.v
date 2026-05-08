module TopModule (
    input  clk,   // Clock signal
    input  d,     // Data input
    input  r,     // Synchronous reset input (active high)
    output reg q  // Output
);

    // Step 2: Register Declaration
    // Declare a register to hold the state of the D flip-flop
    reg q_reg;

    // Step 3: Always Block for D Flip-Flop Logic
    // This block is sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Check the Reset Condition (Synchronous Reset)
        if (r) begin
            q_reg <= 1'b0;  // Reset the flip-flop output to 0
        end else begin
            // D Flip-Flop Operation: Transfer data input 'd' to the output 'q_reg'
            q_reg <= d;
        end
    end

    // Step 4: Output Assignment
    // Assign the value of q_reg to the output q
    assign q = q_reg;

endmodule