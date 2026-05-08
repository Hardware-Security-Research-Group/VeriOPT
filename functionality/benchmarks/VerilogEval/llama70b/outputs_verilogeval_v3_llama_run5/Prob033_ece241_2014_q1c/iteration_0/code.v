module TopModule(
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] s,
    output overflow
);

// Step 1: Define the module and its ports
// (already done in the module declaration)

// Step 2: Add the two 8-bit numbers
// Use the + operator to add the two 8-bit numbers a and b and store the result in a temporary variable.
reg [8:0] temp_sum; // temporary variable to store the sum
always @(*) begin
    // Step 2: Add the two 8-bit numbers
    temp_sum = {1'b0, a} + {1'b0, b}; // add a and b, and store the result in temp_sum
end

// Step 3: Check for overflow
// Check if the result of the addition has overflowed by comparing the most significant bit (MSB) of the result with the MSB of the largest possible 8-bit 2's complement number (i.e., 127).
reg overflow_temp; // temporary variable to store the overflow flag
always @(*) begin
    // Step 3: Check for overflow
    overflow_temp = temp_sum[8]; // check if the MSB of the result is 1 (i.e., overflow)
end

// Step 4: Assign the result to the output port `s`
// Assign the result of the addition to the output port `s`.
always @(*) begin
    // Step 4: Assign the result to the output port `s`
    s = temp_sum[7:0]; // assign the result to the output port s
end

// Step 5: Assign the overflow flag to the output port `overflow`
// Assign the result of the overflow check to the output port `overflow`.
always @(*) begin
    // Step 5: Assign the overflow flag to the output port `overflow`
    overflow = overflow_temp; // assign the overflow flag to the output port overflow
end

endmodule