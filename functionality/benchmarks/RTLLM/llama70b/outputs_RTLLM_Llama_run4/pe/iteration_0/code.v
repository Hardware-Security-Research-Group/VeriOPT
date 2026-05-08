module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] c
);

// Step 1: Declare the accumulator register
reg [31:0] c;

// Step 2: Initialize the accumulator register
initial c = 32'd0;

// Step 3: Implement the always block for accumulator update
always @(posedge clk or posedge rst) begin
    // Step 3: Check the reset signal
    if (rst) begin
        // Step 3: Reset the accumulator register
        c <= 32'd0;
    end else begin
        // Step 4: Multiply and accumulate
        // Step 4: Multiply the input operands (a and b) and add the result to the register (c)
        c <= c + (a * b);
    end
end

endmodule