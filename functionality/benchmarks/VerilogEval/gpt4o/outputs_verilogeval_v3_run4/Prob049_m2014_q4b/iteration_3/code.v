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
        if (!ar) begin
            q <= 1'b0; // Fix: Ensure reset logic correctly resets the output to 0 when reset is active
        end else begin
            // Step 5: D Flip-Flop Logic
            q <= d; // Correctly latch input 'd' to output 'q' on positive edge of clk
        end
    end

endmodule