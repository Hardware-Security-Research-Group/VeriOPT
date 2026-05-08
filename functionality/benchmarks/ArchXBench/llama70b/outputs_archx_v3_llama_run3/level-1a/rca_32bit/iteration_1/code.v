// Define the full_adder module at the top level
// This module was previously defined inside the rca_32bit module, which was causing errors
// FIX: Moved the full_adder module to the top level
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    // Assign sum and cout based on the inputs
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Define the rca_32bit module
module rca_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);

    // Initialize carry wire
    // This wire will be used to connect the carry-out of each full adder to the carry-in of the next full adder
    wire [31:0] carry;

    // Instantiate the first full adder unit
    // This full adder takes the least significant bits of a and b, and the carry-in cin
    full_adder fa0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(carry[0])
    );

    // Instantiate the remaining full adder units
    // These full adders take the corresponding bits of a and b, and the carry-out of the previous full adder
    genvar i;
    generate
        for (i = 1; i < 32; i = i + 1) begin
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i-1]),
                .sum(sum[i]),
                .cout(carry[i])
            );
        end
    endgenerate

    // Connect the final carry-out to the output port
    // This is the most significant bit of the carry wire
    assign cout = carry[31];

endmodule