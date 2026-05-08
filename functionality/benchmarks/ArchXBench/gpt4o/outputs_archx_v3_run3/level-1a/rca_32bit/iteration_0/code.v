// Full Adder Module
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    // Step 3: Full Adder Logic
    assign sum = a ^ b ^ cin; // Sum calculation using XOR gates
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out calculation using AND and OR gates
endmodule

// 32-bit Ripple Carry Adder Module
module rca_32bit (
    input  [31:0] a,      // Step 1: Input operand a (32-bit)
    input  [31:0] b,      // Step 1: Input operand b (32-bit)
    input         cin,    // Step 1: Input carry-in (1-bit)
    output [31:0] sum,    // Step 1: Output sum (32-bit)
    output        cout    // Step 1: Output carry-out (1-bit)
);

    // Step 2: Declare Internal Wires
    wire [32:0] carry;    // Internal wire array for carry propagation

    // Initialize the first carry with cin
    assign carry[0] = cin;

    // Step 4 & 5: Instantiate Full Adders
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : adder_stage
            full_adder fa (
                .a(a[i]),           // Connect a[i] to full adder
                .b(b[i]),           // Connect b[i] to full adder
                .cin(carry[i]),     // Connect carry[i] as carry-in to full adder
                .sum(sum[i]),       // Connect output sum[i] from full adder
                .cout(carry[i+1])   // Connect generated carry-out to next stage
            );
        end
    endgenerate

    // Assign the final carry-out to cout
    assign cout = carry[32];

endmodule