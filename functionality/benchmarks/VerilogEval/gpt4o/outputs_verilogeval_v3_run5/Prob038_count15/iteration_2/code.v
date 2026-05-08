module TopModule (
    input clk,        // Clock input
    input reset,      // Active high synchronous reset input
    output reg [3:0] q // 4-bit output representing the current count
);

    // Fix: Use a single always block for managing both counting and output
    always @(posedge clk) begin
        // Fix: Reset Logic - Synchronously reset the counter
        if (reset) begin
            q <= 4'b0000;  // Reset counter to 0
        end else begin
            // Fix: Counting Logic - Increment the counter by 1
            q <= q + 4'b0001;
        end
    end

endmodule