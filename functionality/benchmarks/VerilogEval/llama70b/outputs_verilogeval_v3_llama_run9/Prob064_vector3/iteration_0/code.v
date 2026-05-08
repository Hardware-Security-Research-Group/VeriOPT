// Step 1: Declare the module TopModule with the specified interface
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

// Step 2: Concatenate the input vectors together
// Use the concatenation operator ({}) to combine the input vectors a, b, c, d, e, and f into a single 30-bit vector
wire [29:0] concatenated_vector;
assign concatenated_vector = {a, b, c, d, e, f}; // Step 2: Concatenate the input vectors

// Step 3: Append two 1 bits to the concatenated vector
// Use the concatenation operator ({}) to append two 1 bits to the concatenated vector
wire [31:0] resulting_vector;
assign resulting_vector = {concatenated_vector, 2'b11}; // Step 3: Append two 1 bits

// Step 4: Split the resulting vector into four 8-bit output vectors
// Use bit-slicing or assignment statements to extract the bits of the resulting vector and assign them to output w, x, y, z
assign w = resulting_vector[31:24]; // Step 4: Extract bits for output w
assign x = resulting_vector[23:16]; // Step 4: Extract bits for output x
assign y = resulting_vector[15:8];  // Step 4: Extract bits for output y
assign z = resulting_vector[7:0];   // Step 4: Extract bits for output z

endmodule