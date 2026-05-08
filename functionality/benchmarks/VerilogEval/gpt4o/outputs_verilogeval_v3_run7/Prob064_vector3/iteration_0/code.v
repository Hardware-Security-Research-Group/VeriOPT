module TopModule(
    input  [4:0] a,
    input  [4:0] b,
    input  [4:0] c,
    input  [4:0] d,
    input  [4:0] e,
    input  [4:0] f,
    output [7:0] w,
    output [7:0] x,
    output [7:0] y,
    output [7:0] z
);

    // Step 2: Input Concatenation
    // Concatenate all 5-bit inputs to form a 30-bit vector
    wire [29:0] concatenated_input = {a, b, c, d, e, f};

    // Step 3: Add Two LSB Bits
    // Append two 1 bits to the 30-bit concatenated vector to form a 32-bit vector
    wire [31:0] extended_input = {concatenated_input, 2'b11};

    // Step 4: Output Assignment
    // Split the 32-bit vector into four 8-bit outputs
    assign w = extended_input[31:24];
    assign x = extended_input[23:16];
    assign y = extended_input[15:8];
    assign z = extended_input[7:0];

endmodule