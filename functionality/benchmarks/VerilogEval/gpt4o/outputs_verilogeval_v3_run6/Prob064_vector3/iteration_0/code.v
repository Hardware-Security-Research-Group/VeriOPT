module TopModule(
    input [4:0] a,
    input [4:0] b,
    input [4:0] c,
    input [4:0] d,
    input [4:0] e,
    input [4:0] f,
    output [7:0] w,
    output [7:0] x,
    output [7:0] y,
    output [7:0] z
);

    // Step 2: Declare an internal wire to hold the concatenated 30-bit input vector
    wire [29:0] concatenated_input;

    // Step 3: Concatenate inputs a, b, c, d, e, and f into a single 30-bit vector
    assign concatenated_input = {a, b, c, d, e, f};

    // Step 4: Append two '1' bits to LSB of the concatenated vector to make it 32 bits
    wire [31:0] concatenated_with_bits = {concatenated_input, 2'b11};

    // Step 5: Split the 32-bit vector into four 8-bit segments for outputs w, x, y, z
    assign w = concatenated_with_bits[31:24]; // Assign bits 31 to 24 to w
    assign x = concatenated_with_bits[23:16]; // Assign bits 23 to 16 to x
    assign y = concatenated_with_bits[15:8];  // Assign bits 15 to 8 to y
    assign z = concatenated_with_bits[7:0];   // Assign bits 7 to 0 to z

endmodule