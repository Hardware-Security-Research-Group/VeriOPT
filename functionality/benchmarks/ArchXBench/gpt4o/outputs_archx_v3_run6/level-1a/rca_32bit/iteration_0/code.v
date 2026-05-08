// Full Adder Module
module full_adder (
    input  a,      // First input bit
    input  b,      // Second input bit
    input  cin,    // Carry-in bit
    output sum,    // Sum output bit
    output cout    // Carry-out bit
);
    // Step 1: Implement Full Adder Logic
    assign sum = a ^ b ^ cin; // Calculate the sum
    assign cout = (a & b) | (b & cin) | (a & cin); // Calculate the carry-out
endmodule

// 32-bit Ripple Carry Adder Module
module rca_32bit (
    input  [31:0] a,    // First 32-bit operand
    input  [31:0] b,    // Second 32-bit operand
    input         cin,  // Initial carry-in bit
    output [31:0] sum,  // 32-bit sum output
    output        cout  // Final carry-out bit
);
    // Step 2: Declare internal wires for carry propagation
    wire [31:0] carry;

    // Step 3: Instantiate Full Adders in the RCA Module
    // First Full Adder (takes cin as carry-in)
    full_adder fa0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(carry[0])
    );

    // Step 3: Connect Full Adders Sequentially
    genvar i;
    generate
        for (i = 1; i < 32; i = i + 1) begin : ripple_adders
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i-1]),
                .sum(sum[i]),
                .cout(carry[i])
            );
        end
    endgenerate

    // Step 4: Assign the Final Carry-out
    assign cout = carry[31];

endmodule