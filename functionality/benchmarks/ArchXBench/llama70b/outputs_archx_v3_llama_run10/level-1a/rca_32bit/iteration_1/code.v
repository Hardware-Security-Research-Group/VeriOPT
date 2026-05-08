// Define the full adder module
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

// Define the 32-bit Ripple Carry Adder module
module rca_32bit(
    input [31:0] a,
    input [31:0] b,
    input cin,
    output [31:0] sum,
    output cout
);
    // Define a wire array to hold the carry-out signals
    wire [31:0] carry;

    // Instantiate 32 full adder modules in a chain
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            // Check if this is the first full adder (i.e., i == 0)
            if (i == 0) begin
                // If it's the first full adder, use the input cin as the carry-in
                full_adder fa(
                   .a(a[i]),  // Input a
                   .b(b[i]),  // Input b
                   .cin(cin),  // Input carry-in
                   .sum(sum[i]),  // Output sum
                   .cout(carry[i])  // Output carry-out
                );
            end else begin
                // If it's not the first full adder, use the previous carry-out as the carry-in
                full_adder fa(
                   .a(a[i]),  // Input a
                   .b(b[i]),  // Input b
                   .cin(carry[i-1]),  // Input carry-in (from previous full adder)
                   .sum(sum[i]),  // Output sum
                   .cout(carry[i])  // Output carry-out
                );
            end
        end
    endgenerate

    // Assign the final carry-out to the output cout
    assign cout = carry[31];
endmodule