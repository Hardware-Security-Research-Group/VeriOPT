// Full Adder Module
module full_adder (
    input  a,     // Single bit from operand a
    input  b,     // Single bit from operand b
    input  cin,   // Carry-in bit
    output sum,   // Resulting sum bit
    output cout   // Resulting carry-out bit
);
    // Full adder logic
    assign sum  = a ^ b ^ cin;               // Step 3: Calculate sum bit
    assign cout = (a & b) | (a & cin) | (b & cin); // Step 3: Calculate carry-out bit
endmodule

// 32-bit Ripple Carry Adder Module
module rca_32bit (
    input  [31:0] a,    // First 32-bit operand
    input  [31:0] b,    // Second 32-bit operand
    input         cin,  // Carry-in bit
    output [31:0] sum,  // 32-bit sum output
    output        cout  // Carry-out bit
);
    // Step 2: Define internal signal for carry propagation
    wire [32:0] carry; // Carry signals between full adders

    // Step 4: Handle the initial carry
    assign carry[0] = cin;

    // Step 6: Implement the full adder loop using generate block
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : adder_loop
            full_adder fa (
                .a(a[i]), 
                .b(b[i]), 
                .cin(carry[i]), 
                .sum(sum[i]), 
                .cout(carry[i + 1])
            );
        end
    endgenerate

    // Step 5: Assign final carry-out
    assign cout = carry[32];

endmodule