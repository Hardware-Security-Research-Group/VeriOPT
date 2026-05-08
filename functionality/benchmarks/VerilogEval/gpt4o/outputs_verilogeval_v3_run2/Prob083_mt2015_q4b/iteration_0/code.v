module TopModule (
    input x,  // Input x
    input y,  // Input y
    output reg z  // Output z
);

// Step 2: Implement the logic for z based on inputs x and y
always @(*) begin
    // If x is 0 and y is 0, then z is 1
    if (x == 0 && y == 0) begin
        z = 1;
    end
    // If x is 1 and y is 0, then z is 0
    else if (x == 1 && y == 0) begin
        z = 0;
    end
    // If x is 0 and y is 1, then z is 0
    else if (x == 0 && y == 1) begin
        z = 0;
    end
    // If x is 1 and y is 1, then z is 1
    else if (x == 1 && y == 1) begin
        z = 1;
    end
end

endmodule