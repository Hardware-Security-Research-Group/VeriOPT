module TopModule (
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

    // Step 2: Concatenate the six 5-bit input vectors into a single 30-bit vector
    wire [29:0] concatenated_input;
    assign concatenated_input = {a, b, c, d, e, f};

    // Step 3: Append two 1 bits to the least significant bits of the 30-bit vector to form a 32-bit vector
    wire [31:0] full_vector;
    assign full_vector = {concatenated_input, 2'b11};

    // Step 4: Split the resulting 32-bit vector into four 8-bit vectors
    // Step 5: Assign these 8-bit vectors to the outputs w, x, y, and z
    assign w = full_vector[31:24];
    assign x = full_vector[23:16];
    assign y = full_vector[15:8];
    assign z = full_vector[7:0];

endmodule