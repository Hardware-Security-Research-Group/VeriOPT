// Step 1: Declare the module named TopModule with specified inputs and outputs
module TopModule (
    input a,    // First input bit
    input b,    // Second input bit
    input cin,  // Carry-in bit
    output cout, // Carry-out bit
    output sum   // Sum bit
);

// Step 2: Logic for Full Adder
// Implement the logic equations for sum and cout
// sum = a XOR b XOR cin
// cout = (a AND b) OR (b AND cin) OR (cin AND a)

// Step 3: Coding the Logic
assign sum = a ^ b ^ cin;  // XOR gates for sum
assign cout = (a & b) | (b & cin) | (cin & a);  // AND and OR gates for cout

// Step 4: Connect the Logic
// The above assign statements connect the logic expressions to the output ports

// Step 5: End the Module
endmodule