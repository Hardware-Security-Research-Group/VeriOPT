// Define the module named 'TopModule'
module TopModule (
    input  clk,  // Clock input
    input  ar,   // Asynchronous reset input (active low)
    input  d,    // Data input
    output reg q // Output of D flip-flop
);

// Fixes implemented: Ensure proper handling of asynchronous reset and stability

// Internal register to debounce the asynchronous reset (ar)
reg ar_sync;

// Always block to debounce the asynchronous reset
always @(posedge clk or negedge ar) begin
    if (!ar) begin
        // If ar is active low, reset the debounce register
        ar_sync <= 1'b0;
    end else begin
        // If ar is not active, synchronize the reset signal with the clock
        ar_sync <= 1'b1;
    end
end

// The main always block is sensitive to the positive edge of clk and the debounced ar_sync
always @(posedge clk or negedge ar_sync) begin
    if (!ar_sync) begin
        // Asynchronous reset: Set q to 0 when ar_sync is active low
        q <= 1'b0;
    end else begin
        // D Flip-Flop Logic: Capture the input d into q on the positive edge of clk
        q <= d;
    end
end

endmodule