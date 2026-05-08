module TopModule(
    input  [7:0] a,
    input  [7:0] b,
    output reg [7:0] s,
    output reg overflow
);

// The module implements an 8-bit adder with overflow detection.
// It takes two 8-bit inputs, a and b, and produces an 8-bit sum, s, and a 1-bit overflow flag.

// Step 1: Define the module and its ports
// (already done in the module declaration)

// Step 2: Add the two 8-bit numbers
// Use the + operator to add the two 8-bit numbers a and b and store the result in a temporary variable.
reg [8:0] temp_sum; // temporary variable to store the sum
always @(*) begin
    // Step 2: Add the two 8-bit numbers
    temp_sum = {1'b0, a} + {1'b0, b}; // add a and b, and store the result in temp_sum
    // Step 3: Assign the result to the output port `s`
    // Assign the result of the addition to the output port `s`.
    s = temp_sum[7:0]; // assign the result to the output port s
    // Step 4: Check for overflow and assign the overflow flag to the output port `overflow`
    // Fix: Correctly calculate the overflow signal by checking the signs of the inputs and the result of the addition
    if (temp_sum[8] == 1'b1) begin
        // If the MSB is 1, it means the result is negative
        if (a[7] == 1'b0 && b[7] == 1'b0) begin
            // If both inputs are positive, an overflow has occurred
            overflow = 1'b1; // Fix: Set overflow to 1 if both inputs are positive
        end else if (a[7] == 1'b1 && b[7] == 1'b1) begin
            // If both inputs are negative, an overflow has occurred
            overflow = 1'b1; // Fix: Set overflow to 1 if both inputs are negative
        end else begin
            overflow = 1'b0; // Fix: Set overflow to 0 if inputs have different signs
        end
    end else begin
        // If the MSB is 0, it means the result is positive
        if (a[7] == 1'b1 && b[7] == 1'b1) begin
            // If both inputs are negative, an overflow has occurred
            overflow = 1'b1; // Fix: Set overflow to 1 if both inputs are negative
        end else begin
            overflow = 1'b0; // Fix: Set overflow to 0 if inputs have same sign or one is negative and one is positive
        end
    end
end

endmodule