// Implementation of the TopModule
module TopModule (
    input [7:0] a, // 8-bit input a
    input [7:0] b, // 8-bit input b
    output [7:0] s, // 8-bit output s
    output overflow // 1-bit output overflow
);

// Step 1: Define the module interface
// The module interface is already defined above

// Step 2: Add the two 8-bit numbers
// Use a built-in Verilog operator (e.g. +) to add the two 8-bit numbers a and b
reg [8:0] sum; // Temporary variable to store the result of the addition
always @(a or b) begin
    // Add the two 8-bit numbers
    sum = {1'b0, a} + {1'b0, b}; // $signed(a) + $signed(b);
end

// Step 3: Check for overflow
// Determine if the result of the addition (sum) has overflowed
// Use a conditional statement (e.g. if) to set the overflow output to 1 if an overflow has occurred, and 0 otherwise
always @(sum) begin
    if (sum[8] != sum[7]) begin
        // Overflow has occurred
        overflow = 1'b1;
    end else begin
        // No overflow
        overflow = 1'b0;
    end
end

// Step 4: Assign the result to the output port s
// Assign the result of the addition (sum) to the output port s
// Use a bit-wise assignment (e.g. s = sum) to assign the result to the output port
always @(sum) begin
    s = sum[7:0]; // Assign the result to the output port s
end

// Step 5: Handle the case where the inputs are signed numbers
// Since the inputs are 2's complement numbers, we need to handle the case where the inputs are negative numbers
// This is already handled in the addition operation

endmodule