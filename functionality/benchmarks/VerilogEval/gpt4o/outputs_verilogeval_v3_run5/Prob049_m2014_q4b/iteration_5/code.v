module TopModule (
    input clk,   // Clock input
    input ar,    // Asynchronous reset (active low)
    input d,     // Data input
    output reg q // Output of the flip-flop
);

// Fix: Initialize q to a known state to avoid unknown initial states
initial begin
    q = 1'b0;
end

// Fix: Ensure the always block handles both clock and asynchronous reset
always @(posedge clk or negedge ar) begin
    // Fix: Apply reset logic, ensuring q is reset to 0 when ar is active low
    if (!ar) begin
        q <= 1'b0; // Reset the output to 0 if reset is active
    end else begin
        // Fix: Update q with the value of d on the positive edge of clk
        q <= d;
    end
end

endmodule