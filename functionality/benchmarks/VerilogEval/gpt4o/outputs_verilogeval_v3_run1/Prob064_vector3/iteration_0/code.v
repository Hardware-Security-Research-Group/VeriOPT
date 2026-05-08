module TopModule(
    input [4:0] a, // 5-bit input vector
    input [4:0] b, // 5-bit input vector
    input [4:0] c, // 5-bit input vector
    input [4:0] d, // 5-bit input vector
    input [4:0] e, // 5-bit input vector
    input [4:0] f, // 5-bit input vector
    output [7:0] w, // 8-bit output vector
    output [7:0] x, // 8-bit output vector
    output [7:0] y, // 8-bit output vector
    output [7:0] z  // 8-bit output vector
);

    // Step 2: Concatenate Input Vectors
    wire [29:0] concatenated_inputs;
    assign concatenated_inputs = {a, b, c, d, e, f};

    // Step 3: Append Two 1 Bits
    wire [31:0] extended_vector;
    assign extended_vector = {concatenated_inputs, 2'b11};

    // Step 4: Split the 32-bit Vector into 8-bit Output Vectors
    assign w = extended_vector[31:24]; // Most significant 8 bits
    assign x = extended_vector[23:16]; // Next 8 bits
    assign y = extended_vector[15:8];  // Following 8 bits
    assign z = extended_vector[7:0];   // Least significant 8 bits

endmodule