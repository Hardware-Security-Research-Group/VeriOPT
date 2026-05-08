module TopModule (
    input a,         // Input bit a
    input b,         // Input bit b
    input cin,       // Carry-in input bit
    output cout,     // Carry-out output bit
    output sum       // Sum output bit
);

// Step 2: Logic for Sum
// Calculate sum using XOR operation: sum = a XOR b XOR cin
assign sum = a ^ b ^ cin;

// Step 3: Logic for Carry-out
// Calculate carry-out using: cout = (a AND b) OR (cin AND (a XOR b))
assign cout = (a & b) | (cin & (a ^ b));

// Step 4: End Module
// Module declaration ends here

endmodule