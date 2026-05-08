module multi_8bit(
    input [7:0] A,        // First 8-bit input operand (multiplicand)
    input [7:0] B,        // Second 8-bit input operand (multiplier)
    output reg [15:0] product // 16-bit output representing the product
);

    // Internal registers for computation
    reg [15:0] result;    // To store intermediate and final results
    reg [7:0] multiplicand; // To hold the value of input A
    reg [7:0] multiplier;   // To hold the value of input B
    integer i;            // Loop counter

    always @(*) begin
        // Step 2: Initialization and Setup
        result = 16'd0;          // Initialize result to zero
        multiplicand = A;        // Assign multiplicand to A
        multiplier = B;          // Assign multiplier to B

        // Step 3: Iterative Shift-and-Add Process
        for (i = 0; i < 8; i = i + 1) begin
            // Substep 3a: Check if the current bit of multiplier is set
            if (multiplier[i]) begin
                result = result + (multiplicand << i); // Add shifted multiplicand to result
            end
        end

        // Step 4: Final Assignment
        product = result; // Assign the final result to the output product
    end
endmodule