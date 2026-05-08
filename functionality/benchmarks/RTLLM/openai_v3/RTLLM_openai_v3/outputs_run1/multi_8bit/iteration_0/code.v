module multi_8bit (
    input [7:0] A,         // Input port: 8-bit multiplicand
    input [7:0] B,         // Input port: 8-bit multiplier
    output reg [15:0] product // Output port: 16-bit product of A and B
);

    // Internal Registers
    reg [15:0] temp_A;    // 16-bit register to store shifted multiplicand
    reg [7:0] temp_B;     // 8-bit register to store the multiplier
    integer i;            // Loop counter

    always @(*) begin
        // Initial Setup
        // Step 3: Initialize product to 0
        product = 16'd0;
        // Extend A to 16 bits by concatenating with 8 zeros, assign to temp_A
        temp_A = {8'd0, A};
        // Assign B to temp_B
        temp_B = B;

        // Shift-and-Add Loop
        // Step 4: Iterate over each bit of temp_B
        for (i = 0; i < 8; i = i + 1) begin
            // If the current LSB of temp_B is 1, add temp_A to product
            if (temp_B[0] == 1'b1) begin
                product = product + temp_A;
            end
            // Shift temp_A left by one bit
            temp_A = temp_A << 1;
            // Shift temp_B right by one bit
            temp_B = temp_B >> 1;
        end
    end

endmodule