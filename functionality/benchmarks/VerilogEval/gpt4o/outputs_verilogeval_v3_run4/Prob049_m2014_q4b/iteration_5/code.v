module TopModule (
    input wire clk,   // Clock input
    input wire ar,    // Asynchronous reset input (active low)
    input wire d,     // Data input
    output reg q      // Data output
);

    // Always block for D Flip-Flop
    // Sensitive to positive edge of clk and negative edge of ar
    always @(posedge clk or negedge ar) begin
        // Fix: Ensure strict handling of asynchronous reset
        if (!ar) 
            q <= 1'b0; // Reset the output to 0 when reset is active
        else
            // D Flip-Flop Logic
            q <= d; // Latch the input 'd' to output 'q' on positive edge of clk
    end

endmodule