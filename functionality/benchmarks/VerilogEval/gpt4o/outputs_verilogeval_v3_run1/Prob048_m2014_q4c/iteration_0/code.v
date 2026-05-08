module TopModule (
    input wire clk,  // Input clock signal
    input wire d,    // Data input
    input wire r,    // Synchronous reset input
    output reg q     // Output of the D flip-flop
);

// Step 3: Always block for D Flip-Flop
always @(posedge clk) begin
    // Step 4: Active High Synchronous Reset Logic
    if (r) begin
        q <= 1'b0;  // If reset is high, set output q to 0
    end else begin
        q <= d;     // Otherwise, capture input d
    end
end

endmodule