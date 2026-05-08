module TopModule (
    input x,     // Step 2: Define input port x
    input y,     // Step 2: Define input port y
    output z     // Step 2: Define output port z
);

// Step 3: Implement the boolean function using bitwise operations
// z = (x ^ y) & x
assign z = (x ^ y) & x; // Step 4: Assign the result of the boolean expression to the output z

endmodule