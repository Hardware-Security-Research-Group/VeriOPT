module TopModule (
    input wire clk,        // Step 1: Declare input port 'clk'
    input wire [7:0] d,    // Step 1: Declare 8-bit input port 'd'
    output wire [7:0] q    // Step 1: Declare 8-bit output port 'q'
);

// Step 2: Declare an 8-bit register to store the data from 'd'
reg [7:0] q_reg = 8'b0; // Fix: Initialize q_reg to zero to ensure a known start state

// Step 3: Implement an always block for D Flip-Flops
always @(posedge clk) begin
    // Step 3a: On the positive edge of 'clk', update 'q_reg' with the value of 'd'
    q_reg <= d;
end

// Step 4: Continuous assignment to output
assign q = q_reg;  // Step 4a: Drive the output 'q' with the value stored in 'q_reg'

endmodule