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

    // Step 2a: Declare a wire to hold the concatenated inputs and the additional 1 bits
    wire [31:0] concatenated_inputs;

    // Step 2b, 2c: Concatenate inputs a, b, c, d, e, f and append two 1 bits
    assign concatenated_inputs = {a, b, c, d, e, f, 2'b11};

    // Step 3a: Assign bits [31:24] to output w
    assign w = concatenated_inputs[31:24];

    // Step 3b: Assign bits [23:16] to output x
    assign x = concatenated_inputs[23:16];

    // Step 3c: Assign bits [15:8] to output y
    assign y = concatenated_inputs[15:8];

    // Step 3d: Assign bits [7:0] to output z
    assign z = concatenated_inputs[7:0];

endmodule