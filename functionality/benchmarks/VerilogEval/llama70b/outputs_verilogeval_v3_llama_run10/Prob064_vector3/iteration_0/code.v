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

// Step 1: Define the Module Interface
// (Already defined in the module declaration above)

// Step 2: Concatenate Input Vectors
// Concatenate the 6 input vectors into a single 30-bit vector
wire [29:0] concatenated_vector;
assign concatenated_vector = {a, b, c, d, e, f}; // Concatenate input vectors

// Step 3: Append Two 1 Bits to the Concatenated Vector
// Append two 1 bits to the concatenated vector to create a 32-bit vector
wire [31:0] appended_vector;
assign appended_vector = {concatenated_vector, 2'b11}; // Append two 1 bits

// Step 4: Split the 32-bit Vector into Output Vectors
// Split the 32-bit vector into four 8-bit output vectors
// Use bit-range notation to extract the corresponding bits from the 32-bit vector
assign w = appended_vector[31:24]; // Extract bits 31:24 for output w
assign x = appended_vector[23:16]; // Extract bits 23:16 for output x
assign y = appended_vector[15:8];  // Extract bits 15:8 for output y
assign z = appended_vector[7:0];   // Extract bits 7:0 for output z

// Step 5: Assign Output Vectors
// (Already done in the previous step)

endmodule