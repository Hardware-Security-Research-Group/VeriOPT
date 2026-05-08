// Module Declaration
module right_shifter (
    input clk,    // Clock signal
    input d,      // 1-bit input to be right-shifted
    output reg [7:0] q  // 8-bit output representing the right-shifted result
);

// Step 2: Register Initialization
// Initialize the q register to 0
initial begin
    q = 8'b00000000;
end

// Step 3: Always Block for Shifting Logic
// Triggered on the rising edge of the clock
always @(posedge clk) begin
    // Step 4: Right Shift Operation
    // Right shift the q register by 1 bit
    q <= (q >> 1);
    // Assign the input signal d to the most significant bit (q[7])
    q[7] <= d;
end

endmodule