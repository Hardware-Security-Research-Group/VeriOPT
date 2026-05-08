module TopModule (
    input  clk,    // Clock input
    input  d,      // Data input
    input  r,      // Reset input (active high)
    output reg q   // Output
);

    // Step 2: Define the Internal Register
    reg q_reg;

    // Step 3: Implement the Always Block
    always @(posedge clk) begin
        // Step 4: Implement the Synchronous Reset Logic
        if (r) begin
            q_reg <= 0; // Reset the output to 0
        end else begin
            // Step 5: Implement the D Flip-Flop Logic
            q_reg <= d; // Store the input 'd' into the flip-flop
        end
    end

    // Step 6: Assign the Output
    assign q = q_reg;

endmodule