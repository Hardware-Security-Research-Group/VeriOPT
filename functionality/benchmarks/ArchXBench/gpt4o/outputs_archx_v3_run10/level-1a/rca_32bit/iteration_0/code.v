// Full Adder Module
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    // Step 3a: Implement the logic for a single full adder
    assign sum = a ^ b ^ cin; // Sum calculation
    assign cout = (a & b) | (b & cin) | (cin & a); // Carry-out calculation
endmodule

// 32-bit Ripple Carry Adder Module
module rca_32bit (
    input  [31:0] a,    // Step 1a/1b: Define input ports
    input  [31:0] b,
    input         cin,
    output [31:0] sum,  // Step 1a/1b: Define output ports
    output        cout
);
    // Step 2a: Declare internal wires for carry signals
    wire [31:0] carry;

    // Step 2b: Instantiate 32 full adder logic units in a chain
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : full_adder_chain
            if (i == 0) begin
                // First full adder, using the external carry-in
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(cin),
                    .sum(sum[i]),
                    .cout(carry[i])
                );
            end else begin
                // Connect full adders sequentially
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry[i-1]), // Step 4a: Connect carry-out to next carry-in
                    .sum(sum[i]),
                    .cout(carry[i])
                );
            end
        end
    endgenerate

    // Step 4c: Connect the carry-out of the last full adder to the output cout
    assign cout = carry[31];
endmodule