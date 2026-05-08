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

// Step 2: Concatenate Inputs
// Concatenate the six 5-bit inputs into a single 30-bit wire
wire [29:0] concatenated_inputs;
assign concatenated_inputs = {a, b, c, d, e, f};

// Step 3: Append LSB Bits
// Append two bits '11' to make a 32-bit wire
wire [31:0] full_data;
assign full_data = {concatenated_inputs, 2'b11};

// Step 4: Split the 32-bit Vector
// Split the 32-bit wire into four 8-bit wires
assign w = full_data[31:24];
assign x = full_data[23:16];
assign y = full_data[15:8];
assign z = full_data[7:0];

endmodule