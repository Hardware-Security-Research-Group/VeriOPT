module TopModule (
    input wire clk,   // Clock input
    input wire ar,    // Asynchronous reset input (active low)
    input wire d,     // Data input
    output reg q      // Data output
);

    // Step 3: Always block for D Flip-Flop
    // Sensitive to positive edge of clk and negative edge of ar
    always @(posedge clk or negedge ar) begin
        // Step 4: Asynchronous Reset Logic
        if (!ar) 
            q <= 1'b0; // Fix: Ensure the reset logic is prioritized to reset the output to 0 when reset is active
        else
            // Step 5: D Flip-Flop Logic
            q <= d; // Latch the input 'd' to output 'q' on positive edge of clk
    end

endmodule