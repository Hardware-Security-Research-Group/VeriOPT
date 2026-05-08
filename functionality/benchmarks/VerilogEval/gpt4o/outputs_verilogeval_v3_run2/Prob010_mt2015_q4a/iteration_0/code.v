module TopModule (
    input x,  // Step 2: Declare input port x
    input y,  // Step 2: Declare input port y
    output z  // Step 2: Declare output port z
);

// Step 3: Implement the Boolean function z = (x^y) & x
wire intermediate;  // Intermediate wire to hold the result of x^y

// Step 3: Calculate the intermediate value of x^y
assign intermediate = x ^ y;

// Step 4: Compute the final output as (x^y) & x
assign z = intermediate & x;  // Step 5: Assign the computed value to the output z

endmodule