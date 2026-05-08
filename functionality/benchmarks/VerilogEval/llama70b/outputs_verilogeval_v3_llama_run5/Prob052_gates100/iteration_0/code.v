module TopModule(
    input [99:0] in,
    output reg out_and,
    output reg out_or,
    output reg out_xor
);

// step1: Declare the module TopModule with the specified input and output ports
// (already done above)

// step2: Implement the 100-input AND gate
// a. Initialize the output of the AND gate to 1
// b. Iterate over all 100 input bits and perform a logical AND operation with the current output and each input bit
// c. Assign the final result to the out_and output
always @(*) begin
    out_and = 1'b1; // Initialize out_and to 1
    // Iterate over all 100 input bits
    for (int i = 0; i < 100; i++) begin
        out_and = out_and & in[i]; // Perform a logical AND operation
    end
end

// step3: Implement the 100-input OR gate
// a. Initialize the output of the OR gate to 0
// b. Iterate over all 100 input bits and perform a logical OR operation with the current output and each input bit
// c. Assign the final result to the out_or output
always @(*) begin
    out_or = 1'b0; // Initialize out_or to 0
    // Iterate over all 100 input bits
    for (int i = 0; i < 100; i++) begin
        out_or = out_or | in[i]; // Perform a logical OR operation
    end
end

// step4: Implement the 100-input XOR gate
// a. Initialize the output of the XOR gate to 0
// b. Iterate over all 100 input bits and perform a logical XOR operation with the current output and each input bit
// c. Assign the final result to the out_xor output
always @(*) begin
    out_xor = 1'b0; // Initialize out_xor to 0
    // Iterate over all 100 input bits
    for (int i = 0; i < 100; i++) begin
        out_xor = out_xor ^ in[i]; // Perform a logical XOR operation
    end
end

endmodule