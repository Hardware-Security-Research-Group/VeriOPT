`timescale 1ns/1ns

// Module Declaration
module multi_8bit (
    input [7:0] A,         // 8-bit multiplicand
    input [7:0] B,         // 8-bit multiplier
    output reg [15:0] product // 16-bit product
);

    // Declare Temporary Registers
    reg [15:0] temp_A;     // Temporary register for multiplicand
    reg [7:0] temp_B;      // Temporary register for multiplier
    integer i;             // Loop variable for iteration

    // Fix: Ensure correct implementation of the shift-and-add multiplication
    always @(*) begin
        product = 16'd0;   // Initialize the product to zero
        temp_A = {8'd0, A}; // Extend A to 16 bits, with lower 8 bits as A
        temp_B = B;        // Copy B to temp_B

        // Multiplication Loop
        for (i = 0; i < 8; i = i + 1) begin
            // Check if the current bit of B is set
            if (temp_B[i])
                product = product + (temp_A << i); // Shift temp_A by the current bit position

            // temp_A is implicitly shifted by the loop iteration
        end
    end

endmodule