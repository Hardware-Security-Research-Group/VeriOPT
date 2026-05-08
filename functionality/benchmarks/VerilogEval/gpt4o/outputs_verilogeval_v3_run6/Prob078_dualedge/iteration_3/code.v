module TopModule (
    input clk,   // Clock input
    input d,     // Data input
    output reg q // Data output
);

// Fix: Positive Edge Update
// Update 'q' directly on the positive edge of 'clk'
always @(posedge clk) begin
    q <= d; // Update 'q' with 'd' on the positive edge
end

// Fix: Negative Edge Update
// Update 'q' directly on the negative edge of 'clk'
always @(negedge clk) begin
    q <= d; // Update 'q' with 'd' on the negative edge
end

endmodule