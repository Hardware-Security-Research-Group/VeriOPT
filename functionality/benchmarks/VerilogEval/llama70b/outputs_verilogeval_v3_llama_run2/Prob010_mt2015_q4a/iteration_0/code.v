// Step 1.1: Define the module name as TopModule
module TopModule(
    // Step 1.2: Declare the input ports x and y
    input x,
    input y,
    // Step 1.3: Declare the output port z
    output z
);

    // Step 2.1: Calculate the XOR of x and y
    // Using the XOR operator (^) in Verilog
    wire xor_result;
    assign xor_result = x ^ y; // XOR operation

    // Step 2.2: Calculate the AND of the result from step 2.1 and x
    // Using the AND operator (&) in Verilog
    wire and_result;
    assign and_result = xor_result & x; // AND operation

    // Step 3.1: Assign the result from step 2.2 to the output port z
    assign z = and_result; // Assign the result to the output port z

endmodule