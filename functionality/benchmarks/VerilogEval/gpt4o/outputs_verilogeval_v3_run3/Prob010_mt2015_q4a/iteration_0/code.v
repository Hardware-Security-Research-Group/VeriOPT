module TopModule (
    input x,       // Step 2: Declare the input port x as a 1-bit input
    input y,       // Step 2: Declare the input port y as a 1-bit input
    output z       // Step 3: Declare the output port z as a 1-bit output
);

    // Step 4: Declare an internal wire for the XOR result
    wire xor_result; 

    // Step 5: Implement the XOR operation between inputs x and y
    assign xor_result = x ^ y;

    // Step 6: Implement the AND operation between the xor_result and x to produce the output z
    assign z = xor_result & x;

endmodule