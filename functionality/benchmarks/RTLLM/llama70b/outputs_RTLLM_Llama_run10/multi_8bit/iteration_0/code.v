module multi_8bit(
    input [7:0] A,
    input [7:0] B,
    output reg [15:0] product
);

// Step 1: Initialization
reg [15:0] temp; // Temporary register to hold intermediate results
reg [2:0] count; // 3-bit register to keep track of the current bit position in the multiplier B
reg [7:0] shift_A; // Register to hold the shifted value of A

// Step 2: Multiplication Loop
always @(*) begin
    // Step 1: Initialization
    if (count == 0) begin
        product = 0; // Initialize product to 0
        count = 0; // Initialize count to 0
        shift_A = A; // Initialize shift_A to A
    end else begin
        // Step 3: Shifting
        shift_A = shift_A << 1; // Shift A left by one bit

        // Step 4: Bit Checking
        if (B[count] == 1) begin
            // Step 2: Addition
            temp = product + shift_A; // Add shifted A to product
            product = temp; // Update product
        end

        // Step 5: Loop Control
        if (count < 7) begin
            count = count + 1; // Increment count
        end
    end
end

// Step 6: Final Result
always @(posedge count[2]) begin
    // Final result is stored in the product register
end

endmodule