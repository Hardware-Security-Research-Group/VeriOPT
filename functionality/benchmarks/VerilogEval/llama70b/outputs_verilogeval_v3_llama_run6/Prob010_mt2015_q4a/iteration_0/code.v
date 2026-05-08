module TopModule(
    input x,
    input y,
    output z
);

// step1: Declare the module and its ports (already done above)

// step2: Implement the XOR operation between x and y
wire xor_result; // temporary wire to hold the XOR result
assign xor_result = x ^ y; // XOR operation: temp = x ^ y

// step3: Implement the AND operation between the result of the XOR operation and x
// assign z = xor_result & x; // This is a direct implementation of the AND operation

// However, to make it clearer, we can break it down into two steps:
wire and_result; // temporary wire to hold the AND result
assign and_result = xor_result & x; // AND operation: z = temp & x

// step4: Assign the result to the output port z
assign z = and_result; // Assign the result to the output port z

endmodule