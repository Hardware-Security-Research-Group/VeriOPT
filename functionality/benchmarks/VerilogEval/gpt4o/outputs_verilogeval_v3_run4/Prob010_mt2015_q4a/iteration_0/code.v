module TopModule (
    input x,     // Step 1: Declare input port x
    input y,     // Step 1: Declare input port y
    output z     // Step 1: Declare output port z
);

// Step 2: Define the logic for z = (x^y) & x
assign z = (x ^ y) & x;

// Step 4: End the module
endmodule