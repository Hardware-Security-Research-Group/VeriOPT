module TopModule(
    input  [4:0] a, // Input port a, 5 bits
    input  [4:0] b, // Input port b, 5 bits
    input  [4:0] c, // Input port c, 5 bits
    input  [4:0] d, // Input port d, 5 bits
    input  [4:0] e, // Input port e, 5 bits
    input  [4:0] f, // Input port f, 5 bits
    output [7:0] w, // Output port w, 8 bits
    output [7:0] x, // Output port x, 8 bits
    output [7:0] y, // Output port y, 8 bits
    output [7:0] z  // Output port z, 8 bits
);

    // Step 2: Concatenate Inputs
    // Concatenate the 5-bit inputs into a single 30-bit vector
    wire [29:0] concatenated_inputs = {a, b, c, d, e, f};

    // Step 3: Append Two '1' Bits
    // Append two '1' bits to the least significant bits of the concatenated vector
    wire [31:0] extended_vector = {concatenated_inputs, 2'b11};

    // Step 4: Split into Outputs
    // Split the 32-bit vector into four 8-bit outputs
    assign w = extended_vector[31:24]; // Assign the highest 8 bits to w
    assign x = extended_vector[23:16]; // Assign the next 8 bits to x
    assign y = extended_vector[15:8];  // Assign the following 8 bits to y
    assign z = extended_vector[7:0];   // Assign the lowest 8 bits to z

endmodule