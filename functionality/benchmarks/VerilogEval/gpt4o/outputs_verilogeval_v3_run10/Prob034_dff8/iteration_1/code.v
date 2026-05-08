module TopModule (
    input clk,        // Step 1: Define input clock signal
    input [7:0] d,    // Step 1: Define 8-bit input data
    output [7:0] q    // Step 1: Define 8-bit output data
);

    // Step 2: Declare an 8-bit register to store the output of the D flip-flops
    reg [7:0] q_reg;

    // Fix: Initialize q_reg to zero to prevent mismatches due to undefined initial state
    initial begin
        q_reg = 8'b0; // Fix: Set initial value of q_reg to 0
    end

    // Step 3: Implement D Flip-Flops
    // Step 3.1: Use an always block sensitive to the positive edge of clk
    // On each positive edge of clk, update q_reg with the value of d
    always @(posedge clk) begin
        q_reg <= d;
    end

    // Step 4: Assign the internal register q_reg to the output q
    assign q = q_reg;

endmodule