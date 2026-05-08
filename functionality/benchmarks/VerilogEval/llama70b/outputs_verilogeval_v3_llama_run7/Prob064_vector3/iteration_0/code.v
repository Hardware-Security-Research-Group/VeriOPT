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

// Step 1: Define the Module and Ports (already done in the module declaration)

// Step 2: Concatenate the Input Vectors
wire [29:0] concat_vector; // 30-bit wire to store the concatenated input vectors
assign concat_vector = {a, b, c, d, e, f}; // concatenate the input vectors

// Step 3: Append Two 1 Bits to the Concatenated Vector
wire [31:0] appended_vector; // 32-bit wire to store the concatenated input vectors with two 1 bits appended
assign appended_vector = {concat_vector, 2'b11}; // append two 1 bits to the concatenated vector

// Step 4: Split the 32-Bit Vector into Output Vectors
assign w = appended_vector[31:24]; // bit-slice the 32-bit vector to get the 8-bit output vector w
assign x = appended_vector[23:16]; // bit-slice the 32-bit vector to get the 8-bit output vector x
assign y = appended_vector[15:8];  // bit-slice the 32-bit vector to get the 8-bit output vector y
assign z = appended_vector[7:0];   // bit-slice the 32-bit vector to get the 8-bit output vector z

endmodule