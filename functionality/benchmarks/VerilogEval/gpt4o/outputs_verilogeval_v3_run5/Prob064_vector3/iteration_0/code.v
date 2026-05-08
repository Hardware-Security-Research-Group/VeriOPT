module TopModule (
    input  [4:0] a, // Step2: Define 5-bit input vector 'a'
    input  [4:0] b, // Step2: Define 5-bit input vector 'b'
    input  [4:0] c, // Step2: Define 5-bit input vector 'c'
    input  [4:0] d, // Step2: Define 5-bit input vector 'd'
    input  [4:0] e, // Step2: Define 5-bit input vector 'e'
    input  [4:0] f, // Step2: Define 5-bit input vector 'f'
    output [7:0] w, // Step3: Define 8-bit output vector 'w'
    output [7:0] x, // Step3: Define 8-bit output vector 'x'
    output [7:0] y, // Step3: Define 8-bit output vector 'y'
    output [7:0] z  // Step3: Define 8-bit output vector 'z'
);

    // Step4: Concatenate input vectors a, b, c, d, e, f into a 30-bit vector
    wire [29:0] concatenated_inputs = {a, b, c, d, e, f};
    
    // Step5: Append two '1' bits to create a 32-bit vector
    wire [31:0] extended_vector = {concatenated_inputs, 2'b11};

    // Step6: Split the 32-bit vector into four 8-bit vectors
    assign w = extended_vector[31:24]; // Step7: Assign to output 'w'
    assign x = extended_vector[23:16]; // Step7: Assign to output 'x'
    assign y = extended_vector[15:8];  // Step7: Assign to output 'y'
    assign z = extended_vector[7:0];   // Step7: Assign to output 'z'

endmodule