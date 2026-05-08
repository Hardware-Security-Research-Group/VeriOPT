module TopModule (
    input clk,           // Clock signal
    input [7:0] d,       // 8-bit input data
    output [7:0] q       // 8-bit output data
);

// Step 2: Define Internal Registers
reg [7:0] q_reg;         // 8-bit register to hold the output values

// Step 3: Implement D Flip-Flops Using an Always Block
always @(posedge clk) begin
    // On the rising edge of clk, store the input data 'd' into the register 'q_reg'
    q_reg <= d;
end

// Step 4: Assign the Register to the Output
assign q = q_reg;        // Connect the register 'q_reg' to the output 'q'

endmodule