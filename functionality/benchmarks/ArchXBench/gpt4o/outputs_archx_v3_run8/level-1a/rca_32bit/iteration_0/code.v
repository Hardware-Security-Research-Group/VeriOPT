// Step 1: Define the Full Adder as a separate module
module full_adder (
    input  a,            // Single bit input
    input  b,            // Single bit input
    input  cin,          // Carry-in bit
    output sum,          // Sum bit
    output cout          // Carry-out bit
);
    // Full adder logic
    assign sum = a ^ b ^ cin;              // Step 6: Compute sum for a full adder
    assign cout = (a & b) | (b & cin) | (a & cin); // Step 6: Compute carry-out for a full adder
endmodule

// Step 2: Declare the 32-bit Ripple Carry Adder module
module rca_32bit (
    input  [31:0] a,     // 32-bit input operand
    input  [31:0] b,     // 32-bit input operand
    input         cin,   // Carry-in bit
    output [31:0] sum,   // 32-bit sum output
    output        cout   // Carry-out bit
);
    // Step 3: Instantiate 32 Full Adders
    wire [31:0] carry;   // Internal carry signals between full adders

    // Step 4: Connect the first full adder with cin as the initial carry-in
    full_adder fa0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(carry[0])
    );

    // Step 4: Instantiate full adders for each bit position, connecting carries
    genvar i;
    generate
        for (i = 1; i < 32; i = i + 1) begin : adder_chain
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i-1]),
                .sum(sum[i]),
                .cout(carry[i])
            );
        end
    endgenerate

    // Step 4: Connect the final carry-out to the output cout
    assign cout = carry[31];

endmodule