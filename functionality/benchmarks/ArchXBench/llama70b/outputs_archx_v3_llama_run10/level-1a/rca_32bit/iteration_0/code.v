// Step 1: Define the full adder module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Implement the logic equations for the sum and carry-out
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 2-5: Implement the 32-bit Ripple Carry Adder
module rca_32bit(
    input [31:0] a,
    input [31:0] b,
    input cin,
    output [31:0] sum,
    output cout
);
    // Step 2: Instantiate the full adder modules
    wire [31:0] carry;
    assign carry[0] = cin;
    
    // Step 3: Connect the carry-out signals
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
    
    // Step 4: Connect the sum signals
    // Already connected in the generate block
    
    // Step 5: Define the input and output ports
    // Already defined in the module signature
    
    // Output the final carry-out signal
    assign cout = carry[31];
endmodule