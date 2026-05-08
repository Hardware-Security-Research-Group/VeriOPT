module TopModule(
    input a,
    input b,
    output sum,
    output cout
);

// Step 1: Declare the Module - This is the declaration of the TopModule with the specified input and output ports.
// The module has two 1-bit inputs (a and b) and two 1-bit outputs (sum and cout).

// Step 2: Implement the Half Adder Logic - The half adder logic is implemented using simple combinational logic.
// The sum output (sum) should be the result of the XOR operation between a and b.
// The carry-out output (cout) should be the result of the AND operation between a and b.

// Step 3: Assign the Outputs - Assign the calculated sum and carry-out values to the corresponding output ports.
assign sum = a ^ b; // Step 2 and 3: Implement the sum output using XOR and assign it to the sum output port
assign cout = a & b; // Step 2 and 3: Implement the carry-out output using AND and assign it to the cout output port

endmodule