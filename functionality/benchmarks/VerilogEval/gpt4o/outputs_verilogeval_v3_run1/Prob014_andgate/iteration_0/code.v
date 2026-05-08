// Step 1: Module Declaration
module TopModule (
    input a,    // Step 2: Input Port Declaration
    input b,    // Step 2: Input Port Declaration
    output out  // Step 2: Output Port Declaration
);

// Step 3: Logic Implementation
assign out = a & b; // Performing AND operation on inputs a and b

endmodule