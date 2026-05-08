module TopModule(
    input a,      // Step 2: Declare input port 'a'
    input b,      // Step 2: Declare input port 'b'
    output sum,   // Step 2: Declare output port 'sum'
    output cout   // Step 2: Declare output port 'cout'
);

// Step 3: Implement the logic for the half adder

// Sum Logic: XOR gate to compute the sum of 'a' and 'b'
assign sum = a ^ b;

// Carry-out Logic: AND gate to compute the carry-out
assign cout = a & b;

// Step 4: End of module

endmodule