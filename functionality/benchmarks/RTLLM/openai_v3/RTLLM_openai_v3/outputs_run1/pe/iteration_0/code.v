module pe(
    input clk,               // Clock signal
    input rst,               // Reset signal (active high)
    input [31:0] a,          // 32-bit input operand A
    input [31:0] b,          // 32-bit input operand B
    output reg [31:0] c      // 32-bit output representing the accumulated result
);

    // Step 3: Always block for accumulation
    // This block is sensitive to the positive edge of clk or rst
    always @(posedge clk or posedge rst) begin
        // Reset logic: Set accumulator to 0 on reset
        if (rst) begin
            c <= 32'b0;
        end else begin
            // Multiplication and accumulation: Add product of a and b to c
            c <= c + (a * b);
        end
    end

endmodule