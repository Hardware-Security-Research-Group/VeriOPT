// Define a Full Adder module
module full_adder(
    input a,      // 1-bit input operand A
    input b,      // 1-bit input operand B
    input cin,    // Carry-in input
    output sum,   // 1-bit sum output
    output cout   // Carry-out output
);
    // Full adder logic
    assign sum = a ^ b ^ cin;    // Sum calculation
    assign cout = (a & b) | (b & cin) | (cin & a); // Carry-out calculation
endmodule

// Define the 8-bit Adder module
module adder_8bit(
    input [7:0] a,   // 8-bit input operand A
    input [7:0] b,   // 8-bit input operand B
    input cin,       // Carry-in input
    output [7:0] sum, // 8-bit sum output
    output cout      // Carry-out output
);

    // Declare internal wires for carry between full adders
    wire [7:0] carry;

    // Step 3a: Instantiate full adder for LSB (0th bit)
    full_adder fa0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(carry[0])
    );

    // Step 3b: Instantiate full adders for bits 1 to 6
    genvar i;
    generate
        for (i = 1; i < 7; i = i + 1) begin : gen_full_adders
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i-1]),
                .sum(sum[i]),
                .cout(carry[i])
            );
        end
    endgenerate

    // Step 3c: Instantiate full adder for MSB (7th bit)
    full_adder fa7 (
        .a(a[7]),
        .b(b[7]),
        .cin(carry[6]),
        .sum(sum[7]),
        .cout(cout)
    );

endmodule