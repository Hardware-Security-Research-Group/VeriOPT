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
// Define the module name as TopModule and declare the input and output ports
// input ports: a (5 bits), b (5 bits), c (5 bits), d (5 bits), e (5 bits), and f (5 bits)
// output ports: w (8 bits), x (8 bits), y (8 bits), and z (8 bits)

// Step 2: Concatenate the Input Vectors
// Concatenate the input vectors a, b, c, d, e, and f to form a single 30-bit vector
wire [29:0] concatenated_vector; // Declare a wire to hold the concatenated vector
assign concatenated_vector = {a, b, c, d, e, f}; // Concatenate the input vectors using the {} operator

// Step 3: Append Two 1 Bits to the Concatenated Vector
// Append two 1 bits to the LSB positions of the concatenated vector
wire [31:0] output_vector; // Declare a wire to hold the output vector
assign output_vector = {concatenated_vector, 2'b11}; // Append two 1 bits to the concatenated vector

// Step 4: Split the Concatenated Vector into Output Vectors
// Split the concatenated vector into four 8-bit output vectors: w, x, y, and z
// Use bit-slicing to extract the corresponding bits from the concatenated vector and assign them to the output vectors
assign w = output_vector[31:24]; // Assign the MSB 8 bits to output w
assign x = output_vector[23:16]; // Assign the next 8 bits to output x
assign y = output_vector[15:8]; // Assign the next 8 bits to output y
assign z = output_vector[7:0]; // Assign the LSB 8 bits to output z

// Step 5: Assign the Output Vectors
// Assign the output vectors w, x, y, and z to the corresponding output ports
// This step is already accomplished in Step 4

endmodule