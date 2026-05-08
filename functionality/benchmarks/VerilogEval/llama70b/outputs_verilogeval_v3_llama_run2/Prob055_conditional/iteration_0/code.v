module TopModule(
    input [7:0] a,
    input [7:0] b,
    input [7:0] c,
    input [7:0] d,
    output [7:0] min
);

// Step 1: Declare the module
// Declaring the input ports a, b, c, and d.
// Declaring the output port min.

// Step 2: Determine the minimum value
// Comparing the input values a, b, c, and d to determine the minimum value.
// Using standard comparison operators (e.g., <, >) to compare the values.
reg [7:0] min_val;

always @(a or b or c or d) begin
    // Step 3: Assign the minimum value to the output port
    // Comparing a and b to determine the minimum of the two.
    if (a < b) begin
        min_val = a;
    end else begin
        min_val = b;
    end

    // Comparing the result from step 2a with c to determine the minimum of the three.
    if (min_val > c) begin
        min_val = c;
    end

    // Comparing the result from step 2b with d to determine the minimum of the four.
    if (min_val > d) begin
        min_val = d;
    end

    // Assigning the minimum value to the output port min.
    min = min_val;
end

endmodule