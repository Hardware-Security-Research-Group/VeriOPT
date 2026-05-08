module multi_8bit (
    input [7:0] A,         // First 8-bit input operand (multiplicand)
    input [7:0] B,         // Second 8-bit input operand (multiplier)
    output reg [15:0] product // 16-bit output for the product
);

    // Internal registers declaration
    reg [15:0] accumulator; // Accumulates the sum of partial products
    reg [7:0] multiplicand; // Holds the multiplicand (A)
    reg [7:0] multiplier;   // Holds the multiplier (B)
    integer i;              // Counter for loop iteration

    // Begin multiplication process
    always @* begin
        // Step 2: Initialize Registers
        accumulator = 16'b0; // Initialize accumulator to zero
        multiplicand = A;    // Assign input A to multiplicand
        multiplier = B;      // Assign input B to multiplier

        // Step 3: Process Multiplication
        for (i = 0; i < 8; i = i + 1) begin
            // Sub-step 3a: Check if LSB of multiplier is 1
            if (multiplier[0]) begin
                // Fix: Add multiplicand shifted by i to accumulator
                accumulator = accumulator + (multiplicand << i); // Correct addition with shift based on current bit position
            end
            // Sub-step 3c: Right shift multiplier
            multiplier = multiplier >> 1; // Correctly shift multiplier to process next bit
        end

        // Step 4: Assign the Result
        product = accumulator; // Assign accumulator to product
    end

endmodule