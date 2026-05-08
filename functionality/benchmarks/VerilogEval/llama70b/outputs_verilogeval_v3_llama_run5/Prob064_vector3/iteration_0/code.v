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

// Step 1: Declare the module and its ports (already done above)

// Step 2: Concatenate the input vectors
// Concatenate the input vectors a, b, c, d, e, and f into a single 30-bit vector
wire [29:0] concatenated_vector; // Declare the concatenated vector
assign concatenated_vector = {a, b, c, d, e, f}; // Concatenate the input vectors

// Step 3: Append two 1 bits to the concatenated vector
// Append two 1 bits to the end of the concatenated vector to create a 32-bit vector
wire [31:0] output_vector; // Declare the output vector
assign output_vector = {concatenated_vector, 2'b11}; // Append two 1 bits to the concatenated vector

// Step 4: Split the 32-bit vector into output vectors
// Split the 32-bit vector into four 8-bit output vectors: w, x, y, and z
// Use bit-range selection to extract the corresponding bits from the 32-bit vector for each output vector
assign w = output_vector[31:24]; // Assign the extracted bits to output w
assign x = output_vector[23:16]; // Assign the extracted bits to output x
assign y = output_vector[15:8]; // Assign the extracted bits to output y
assign z = output_vector[7:0]; // Assign the extracted bits to output z

// Step 5: Assign the output vectors (already done in Step 4)

endmodule