// Step 1: Define the 8-bit Adder Module
module adder_8bit (
    input [7:0] a,      // 8-bit input operand A
    input [7:0] b,      // 8-bit input operand B
    input Cin,          // Carry-in input
    output [7:0] y,     // 8-bit output sum
    output Co           // Carry-out output
);
    // Internal wire for carry generation
    wire [8:0] carry;

    // Assign carry-in to the first carry bit
    assign carry[0] = Cin;

    // Perform bitwise addition and carry generation
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : adder_loop
            assign y[i] = a[i] ^ b[i] ^ carry[i]; // Sum bit
            assign carry[i+1] = (a[i] & b[i]) | (a[i] & carry[i]) | (b[i] & carry[i]); // Carry-out bit
        end
    endgenerate

    // Assign the final carry-out
    assign Co = carry[8];
endmodule

// Step 2: Design the 16-bit Adder Module
module adder_16bit (
    input [15:0] a,     // 16-bit input operand A
    input [15:0] b,     // 16-bit input operand B
    input Cin,          // Carry-in input
    output [15:0] y,    // 16-bit output sum
    output Co           // Carry-out output
);

    // Internal wires to connect the two 8-bit adders
    wire [7:0] y_lower;
    wire [7:0] y_upper;
    wire carry_lower;
    wire carry_upper;

    // Step 3: Connect the 8-bit Adders
    // Instantiate the first 8-bit adder for lower bits
    adder_8bit adder_lower (
        .a(a[7:0]),
        .b(b[7:0]),
        .Cin(Cin),
        .y(y_lower),
        .Co(carry_lower)
    );

    // Instantiate the second 8-bit adder for upper bits
    adder_8bit adder_upper (
        .a(a[15:8]),
        .b(b[15:8]),
        .Cin(carry_lower), // Connect carry-out of lower adder to carry-in of upper adder
        .y(y_upper),
        .Co(carry_upper)
    );

    // Step 4: Handle Carry Propagation
    // Assign the outputs of the two instances to the final outputs
    assign y[7:0] = y_lower;
    assign y[15:8] = y_upper;
    assign Co = carry_upper;

endmodule