module TopModule (
    input clk,    // Clock signal
    input ar,     // Asynchronous reset (active low)
    input d,      // Data input
    output reg q  // Data output
);

    // Step 3: Implement the Always Block for D Flip-Flop Logic
    // The always block is sensitive to the positive edge of the clock or the negative edge of the asynchronous reset
    always @(posedge clk or negedge ar) begin
        // Substep 3a: Check for the asynchronous reset
        if (!ar) begin
            q <= 0;  // If reset is active (ar is 0), set q to 0
        end
        else begin
            q <= d;  // Substep 3b: On clock edge, capture the input d into q
        end
    end

    // No additional logic needed for the output connection, as q is already defined as a reg and output
    // Ensure asynchronous reset is properly handled in the testbench and environment
endmodule