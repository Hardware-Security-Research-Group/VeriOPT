module TopModule(
    input clk,          // Module Declaration - Define input port clk (1 bit)
    input [7:0] d,      // Module Declaration - Define input port d (8 bits)
    output [7:0] q      // Module Declaration - Define output port q (8 bits)
);

// Internal Register Declaration
reg [7:0] q_reg;        // Declare an 8-bit register to store the state of 8 D flip-flops

// Fix: Initialize q_reg to a known state to avoid undefined initial state
initial begin
    q_reg = 8'b0;       // Initialize q_reg to zero
end

// D Flip-Flop Implementation
always @(posedge clk) begin
    q_reg <= d;         // On positive edge of clk, the input d is assigned to q_reg
end

// Output Assignment
assign q = q_reg;       // Assign the state of q_reg to the output q

endmodule               // Endmodule