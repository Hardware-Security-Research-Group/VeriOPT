`timescale 1ns/1ns

// Module Declaration
module right_shifter (
    input clk,           // Clock signal for synchronous operation
    input d,             // Input signal to be right-shifted
    output reg [7:0] q   // Output signal representing the right-shifted result
);

// Initialization
// Initialize the register q to 0
initial begin
    q = 8'b0;
end

// Always Block for Synchronous Operation
// Implement an always block that is sensitive to the positive edge of the clk signal
always @(posedge clk) begin
    // Perform right shift and insert new input bit into the most significant bit
    q <= {d, q[7:1]};
end

// Endmodule
endmodule