module TopModule (
    input [4:0] a, // 5-bit input
    input [4:0] b, // 5-bit input
    input [4:0] c, // 5-bit input
    input [4:0] d, // 5-bit input
    input [4:0] e, // 5-bit input
    input [4:0] f, // 5-bit input
    output [7:0] w, // 8-bit output
    output [7:0] x, // 8-bit output
    output [7:0] y, // 8-bit output
    output [7:0] z  // 8-bit output
);

// Step 2: Concatenate the six 5-bit input vectors to form a 30-bit vector
wire [29:0] concatenated_inputs = {a, b, c, d, e, f};

// Step 3: Append two 1 bits to the LSB to make it a 32-bit vector
wire [31:0] extended_vector = {concatenated_inputs, 2'b11};

// Step 4: Split the 32-bit vector into four 8-bit output vectors
// Step 5: Assign each 8-bit segment to the respective output
assign w = extended_vector[31:24];
assign x = extended_vector[23:16];
assign y = extended_vector[15:8];
assign z = extended_vector[7:0];

endmodule