module TopModule (
    input clk,          // Step 1: Declare input port for clock signal
    input [7:0] d,      // Step 1: Declare 8-bit input port for data
    output [7:0] q      // Step 1: Declare 8-bit output port for data
);

    reg [7:0] q_reg;    // Step 2: Declare an 8-bit register to hold output values

    // Fix: Initialize q_reg to zero to ensure known state at start
    initial begin
        q_reg = 8'b0;   // Initialize q_reg to all zeros
    end

    // Step 3: Implement an always block triggered by the positive edge of the clock
    always @(posedge clk) begin
        q_reg <= d;     // Step 3: On each positive edge, assign input d to register q_reg
    end

    // Step 4: Assign the value of q_reg to output q
    assign q = q_reg;

endmodule