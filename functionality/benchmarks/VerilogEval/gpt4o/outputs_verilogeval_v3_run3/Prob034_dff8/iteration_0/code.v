module TopModule(
    input clk,          // Step 1: Module Declaration - Define input port clk (1 bit)
    input [7:0] d,      // Step 1: Module Declaration - Define input port d (8 bits)
    output [7:0] q      // Step 1: Module Declaration - Define output port q (8 bits)
);

// Step 2: Internal Register Declaration
reg [7:0] q_reg;        // Declare an 8-bit register to store the state of 8 D flip-flops

// Step 3: D Flip-Flop Implementation
always @(posedge clk) begin
    q_reg <= d;         // On positive edge of clk, the input d is assigned to q_reg
end

// Step 4: Output Assignment
assign q = q_reg;       // Assign the state of q_reg to the output q

endmodule               // Step 5: Endmodule