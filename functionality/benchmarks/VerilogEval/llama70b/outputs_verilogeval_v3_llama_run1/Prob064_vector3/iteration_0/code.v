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

// Step 1: Define the module and ports (already done above)

// Step 2: Concatenate the input vectors
// Concatenate the input vectors a, b, c, d, e, and f into a single 30-bit vector
wire [29:0] concat_vector;
assign concat_vector = {a, b, c, d, e, f}; // Step 2: Concatenate the input vectors

// Step 3: Append two 1 bits to the concatenated vector
// Append two 1 bits to the concatenated vector to create a 32-bit vector
wire [31:0] appended_vector;
assign appended_vector = {concat_vector, 2'b11}; // Step 3: Append two 1 bits to the concatenated vector

// Step 4: Split the 32-bit vector into output vectors
// Split the 32-bit vector into four 8-bit output vectors w, x, y, and z
assign w = appended_vector[31:24]; // Step 4: Split the 32-bit vector into output vectors
assign x = appended_vector[23:16];
assign y = appended_vector[15:8];
assign z = appended_vector[7:0]; // Step 5: Assign the output vectors

// Step 5: Assign the output vectors (already done above)

endmodule