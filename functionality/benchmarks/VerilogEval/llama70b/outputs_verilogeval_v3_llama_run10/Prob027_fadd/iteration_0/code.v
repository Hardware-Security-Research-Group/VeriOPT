// Implementation of a full adder
module TopModule(
    input a,
    input b,
    input cin,
    output cout,
    output sum
);

// Step 1: Module Declaration is already done above
// This module is named 'TopModule' as per the requirements

// Step 2: Implementation of Full Adder Logic
// Calculate sum using XOR operation
// This is done using the XOR operator (^) in Verilog
assign sum = a ^ b ^ cin; // Implementation of sum = a XOR b XOR cin

// Calculate cout using AND and OR operations
// This is done using the AND (&) and OR (|) operators in Verilog
assign cout = (a & b) | (a & cin) | (b & cin); // Implementation of cout = (a AND b) OR (a AND cin) OR (b AND cin)

// Step 3: Assignment of Outputs is already done in Step 2
// The calculated sum and cout are assigned to the output ports

endmodule