module TopModule (
    input  [7:0] a,
    input  [7:0] b,
    input  [7:0] c,
    input  [7:0] d,
    output reg [7:0] min
);

// Step 2a: Declare a register to hold the minimum value
reg [7:0] min_value;

// Step 3: Use an always block to implement the comparison logic
always @(*) begin
    // Step 3b: Compare the values of a, b, c, and d to find the minimum
    if (a < b) begin
        if (a < c) begin
            if (a < d) begin
                min_value = a; // a is the smallest
            end else begin
                min_value = d; // d is the smallest
            end
        end else begin
            if (c < d) begin
                min_value = c; // c is the smallest
            end else begin
                min_value = d; // d is the smallest
            end
        end
    end else begin
        if (b < c) begin
            if (b < d) begin
                min_value = b; // b is the smallest
            end else begin
                min_value = d; // d is the smallest
            end
        end else begin
            if (c < d) begin
                min_value = c; // c is the smallest
            end else begin
                min_value = d; // d is the smallest
            end
        end
    end
end

// Step 4a: Assign the register min_value to the output min
assign min = min_value;

endmodule