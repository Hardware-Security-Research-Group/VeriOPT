// Define the full_adder module
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    // Implement the full adder logic
    assign sum = a ^ b ^ cin; // Calculate the sum
    assign cout = (a & b) | (a & cin) | (b & cin); // Calculate the carry-out
endmodule

// Define the rca_32bit module
module rca_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);
    // Instantiate 32 full adder units
    wire [31:0] carry;
    assign carry[0] = cin; // Initialize the carry-in for the first full adder
    
    // Instantiate the first full adder
    full_adder fa0 (.a(a[0]), .b(b[0]), .cin(carry[0]), .sum(sum[0]), .cout(carry[1]));
    
    // Instantiate the remaining 30 full adders
    for (genvar i = 1; i < 31; i++) begin
        full_adder fa_i (.a(a[i]), .b(b[i]), .cin(carry[i]), .sum(sum[i]), .cout(carry[i+1]));
    end
    
    // Instantiate the last full adder
    full_adder fa_31 (.a(a[31]), .b(b[31]), .cin(carry[31]), .sum(sum[31]), .cout(cout));
endmodule