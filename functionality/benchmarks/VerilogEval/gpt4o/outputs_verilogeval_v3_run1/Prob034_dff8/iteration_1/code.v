module TopModule (
    input clk,           // Clock signal
    input [7:0] d,       // 8-bit input data
    output [7:0] q       // 8-bit output data
);

// Step 2: Define Internal Registers
// Fix: Initialize the 8-bit register to zero to ensure known state at start
reg [7:0] q_reg = 8'b0;  

// Step 3: Implement D Flip-Flops Using an Always Block
always @(posedge clk) begin
    // On the rising edge of clk, store the input data 'd' into the register 'q_reg'
    q_reg <= d;
end

// Step 4: Assign the Register to the Output
assign q = q_reg;        // Connect the register 'q_reg' to the output 'q'

endmodule