module TopModule (
    input  [4:0] a, // 5-bit input
    input  [4:0] b, // 5-bit input
    input  [4:0] c, // 5-bit input
    input  [4:0] d, // 5-bit input
    input  [4:0] e, // 5-bit input
    input  [4:0] f, // 5-bit input
    output [7:0] w, // 8-bit output
    output [7:0] x, // 8-bit output
    output [7:0] y, // 8-bit output
    output [7:0] z  // 8-bit output
);

    // Step 2: Concatenation Logic
    // Concatenate all 5-bit inputs (a, b, c, d, e, f) to form a 30-bit vector
    // Add two '1' bits in the least significant positions to form a 32-bit vector
    wire [31:0] concatenated_input = {a, b, c, d, e, f, 2'b11};

    // Step 3: Output Assignment
    // Split the 32-bit concatenated vector into four 8-bit output vectors
    assign w = concatenated_input[31:24]; // Assign the most significant 8-bits to w
    assign x = concatenated_input[23:16]; // Assign the next 8-bits to x
    assign y = concatenated_input[15:8];  // Assign the next 8-bits to y
    assign z = concatenated_input[7:0];   // Assign the least significant 8-bits to z

endmodule