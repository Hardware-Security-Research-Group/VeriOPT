module TopModule (
    input clk,   // Clock input
    input d,     // Data input
    output reg q // Data output
);

// Internal register to store the previous value of 'd'
reg d_prev;

// Fix: Positive Edge Capture
// Capture the value of 'd' on the positive edge of 'clk'
always @(posedge clk) begin
    d_prev <= d;  // Store the current value of 'd' in 'd_prev'
    q <= d_prev;  // Update 'q' with the value stored in 'd_prev'
end

// Fix: Negative Edge Capture
// Capture the value of 'd' on the negative edge of 'clk'
always @(negedge clk) begin
    d_prev <= d;  // Store the current value of 'd' in 'd_prev'
    q <= d_prev;  // Update 'q' with the value stored in 'd_prev'
end

endmodule