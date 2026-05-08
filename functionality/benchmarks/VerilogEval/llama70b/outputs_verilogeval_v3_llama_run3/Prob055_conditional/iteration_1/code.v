// Step 1: Define the module interface
// Fix: Changed the output port 'min' from 'wire' to 'reg' to make it a valid l-value
module TopModule(
    input [7:0] a,  // input a (8 bits)
    input [7:0] b,  // input b (8 bits)
    input [7:0] c,  // input c (8 bits)
    input [7:0] d,  // input d (8 bits)
    output reg [7:0] min  // output min (8 bits)
);

// Step 2: Determine the minimum value
// Step 3: Assign the minimum value to the output
// Step 4: Implement the comparison logic
// Using a series of if-else statements to compare the input values
always @(*) begin
    // Step 5: Handle ties, assign any of the tied minimum values to the output
    if (a <= b && a <= c && a <= d) begin
        // a is the minimum value
        min = a;  // Assigning the minimum value to the output port 'min'
    end else if (b <= a && b <= c && b <= d) begin
        // b is the minimum value
        min = b;  // Assigning the minimum value to the output port 'min'
    end else if (c <= a && c <= b && c <= d) begin
        // c is the minimum value
        min = c;  // Assigning the minimum value to the output port 'min'
    end else begin
        // d is the minimum value
        min = d;  // Assigning the minimum value to the output port 'min'
    end
end

endmodule