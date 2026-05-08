module TopModule(
    input clk,          // Clock signal (input, 1 bit)
    input [7:0] d,      // Data input (input, 8 bits)
    output [7:0] q      // Data output (output, 8 bits)
);

// Step 2: Declare an 8-bit register to store the current state of the flip-flops
reg [7:0] q_reg;

// Step 3: Always block to implement D flip-flops
// This block is sensitive to the positive edge of the clock signal
always @(posedge clk) begin
    // Update the register with the input data
    q_reg <= d;
end

// Step 4: Continuous assignment for output
// Assign the value of the register to the output
assign q = q_reg;

endmodule