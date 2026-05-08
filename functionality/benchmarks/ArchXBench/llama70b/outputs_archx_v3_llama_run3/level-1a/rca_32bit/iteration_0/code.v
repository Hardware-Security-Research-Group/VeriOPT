// Step 1: Define the module and its ports
module rca_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);

// Step 2: Design a full adder unit
// Define a full adder module
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 3: Instantiate 32 full adder units
// Initialize carry wire
wire [31:0] carry;

// Step 4: Connect full adder units in a ripple carry chain
// Instantiate full adder units and connect them in a chain
full_adder fa0 (
    .a(a[0]),
    .b(b[0]),
    .cin(cin),
    .sum(sum[0]),
    .cout(carry[0])
);

// Step 5: Instantiate remaining full adder units
genvar i;
generate
    for (i = 1; i < 32; i++) begin
        full_adder fa (
            .a(a[i]),
            .b(b[i]),
            .cin(carry[i-1]),
            .sum(sum[i]),
            .cout(carry[i])
        );
    end
endgenerate

// Step 6: Connect final carry-out to output port
assign cout = carry[31];

endmodule