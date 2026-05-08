// Step 1: Define the Full Adder Module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Implement Full Adder Logic
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 2-5: Implement the 32-bit Ripple Carry Adder
module rca_32bit(
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);
    // Step 2: Instantiate Full Adder Modules
    wire [31:0] carry;
    assign carry[0] = cin;

    // Step 3: Connect Full Adder Modules
    genvar i;
    generate
        for (i = 0; i < 32; i++) begin
            full_adder fa(
                .a(a[i]),
                .b(b[i]),
                .cin(i == 0 ? cin : carry[i-1]),
                .sum(sum[i]),
                .cout(carry[i])
            );
        end
    endgenerate

    // Step 4-5: Implement Full Adder Logic and Combine Full Adder Modules
    assign cout = carry[31];
endmodule