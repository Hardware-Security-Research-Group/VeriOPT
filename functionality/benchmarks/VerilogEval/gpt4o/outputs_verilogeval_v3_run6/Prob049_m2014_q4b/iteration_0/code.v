module TopModule (
    input clk,     // Clock input
    input ar,      // Asynchronous reset input (active low)
    input d,       // Data input
    output reg q   // Output of the D flip-flop
);

    // Step 3: Always block for D Flip-Flop Operation
    // Sensitive to positive edge of clk and negative edge of ar
    always @(posedge clk or negedge ar) begin
        // Step 4: Asynchronous Reset Logic
        if (!ar) begin
            q <= 0;  // Asynchronous reset active, set q to 0
        end else begin
            // Step 5: Positive Edge-Triggered Logic
            q <= d;  // On clock edge, update q with d
        end
    end

endmodule