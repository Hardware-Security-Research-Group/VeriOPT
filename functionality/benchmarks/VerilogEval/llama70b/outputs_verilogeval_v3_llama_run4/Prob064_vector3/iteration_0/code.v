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

// Step 1: Declare the module and define the input and output ports
// This is the declaration of the module and its ports as per the problem statement
// We are declaring the module name as 'TopModule' and defining the input and output ports
// The input ports are a, b, c, d, e, and f, each of 5 bits
// The output ports are w, x, y, and z, each of 8 bits

// Step 2: Concatenate the input vectors into a single 30-bit vector
// We will use the concat operator to concatenate the input vectors
// This step is necessary to combine all the input vectors into one
// We are concatenating the input vectors in the order a, b, c, d, e, f
wire [29:0] concatenated_vector;
assign concatenated_vector = {a, b, c, d, e, f}; // concatenate a, b, c, d, e, f
// This line of code concatenates the input vectors into a single 30-bit vector

// Step 3: Append two 1 bits to the concatenated vector to make it a 32-bit vector
// We will use the concat operator again to append the two 1 bits
// This step is necessary to append the two 1 bits to the concatenated vector
// We are appending two 1 bits to the end of the concatenated vector
wire [31:0] appended_vector;
assign appended_vector = {concatenated_vector, 2'b11}; // append two 1 bits
// This line of code appends two 1 bits to the concatenated vector

// Step 4: Split the 32-bit vector into four 8-bit output vectors
// We will use bit slicing to split the vector into four parts
// This step is necessary to split the 32-bit vector into four output vectors
// We are splitting the 32-bit vector into four 8-bit output vectors: w, x, y, and z
assign w = appended_vector[31:24]; // MSB 8 bits
assign x = appended_vector[23:16]; // next 8 bits
assign y = appended_vector[15:8];  // next 8 bits
assign z = appended_vector[7:0];   // LSB 8 bits
// These lines of code split the 32-bit vector into four 8-bit output vectors

endmodule