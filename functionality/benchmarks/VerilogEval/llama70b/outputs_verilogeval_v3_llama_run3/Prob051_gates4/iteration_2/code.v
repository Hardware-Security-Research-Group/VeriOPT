module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

    // Step 1: Define the module and its ports (already done above)

    // Step 2: Implement the 4-input AND gate
    // Use a logical AND operator (&) to implement the 4-input AND gate
    // The output out_and should be the result of the AND operation on all four input bits in[3:0]
    // FIX: Use the correct bits of the input vector in the AND operation
    assign out_and = in[3] & in[2] & in[1] & in[0]; // Implementation of 4-input AND gate

    // Step 3: Implement the 4-input OR gate
    // Use a logical OR operator (|) to implement the 4-input OR gate
    // The output out_or should be the result of the OR operation on all four input bits in[3:0]
    // FIX: Use the correct bits of the input vector in the OR operation
    assign out_or = in[3] | in[2] | in[1] | in[0]; // Implementation of 4-input OR gate

    // Step 4: Implement the 4-input XOR gate
    // Use a logical XOR operator (^) to implement the 4-input XOR gate
    // The output out_xor should be the result of the XOR operation on all four input bits in[3:0]
    // FIX: Use the correct bits of the input vector in the XOR operation
    assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0]; // Implementation of 4-input XOR gate

    // Add debug statements to print out the values of the input and output signals
    always @(*) begin
        $display("in: %b, out_and: %b, out_or: %b, out_xor: %b", in, out_and, out_or, out_xor);
    end

endmodule