// Full Adder Module: A helper module to implement a single full adder logic
module full_adder (
    input  a,         // Single bit input from operand a
    input  b,         // Single bit input from operand b
    input  cin,       // Carry-in input
    output sum,       // Sum output
    output cout       // Carry-out output
);
    // Full adder logic: Sum and Carry-out
    assign sum = a ^ b ^ cin;      // XOR for sum
    assign cout = (a & b) | (b & cin) | (a & cin); // OR of ANDs for carry-out
endmodule

// 32-bit Ripple Carry Adder Module
module rca_32bit (
    input  [31:0] a,   // First 32-bit operand
    input  [31:0] b,   // Second 32-bit operand
    input         cin, // Carry-in bit
    output [31:0] sum, // 32-bit sum output
    output        cout // Carry-out bit
);

    // Step 2: Intermediate Carry Wires
    wire [31:0] carry;

    // Step 3: Instantiate Full Adders
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : adder_stage
            if (i == 0) begin
                // First full adder uses cin as carry-in
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(cin),
                    .sum(sum[i]),
                    .cout(carry[i])
                );
            end else begin
                // Remaining full adders use carry from previous stage
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry[i-1]),
                    .sum(sum[i]),
                    .cout(carry[i])
                );
            end
        end
    endgenerate

    // Step 4: Connect Final Carry-out
    assign cout = carry[31];

endmodule