// Step 1: Define the full adder unit
module full_adder(
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    // Implement the full adder logic
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 2: Define the 32-bit Ripple Carry Adder module
module rca_32bit(
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);

    // Step 3: Instantiate 32 full adder units
    wire [31:0] c;
    assign c[0] = cin;
    full_adder fa0(a[0], b[0], c[0], sum[0], c[1]);
    // Step 4: Connect the inputs and outputs of the full adder units
    for (genvar i = 1; i < 32; i++) begin
        full_adder fai(a[i], b[i], c[i], sum[i], c[i+1]);
    end
    // Step 5: Define the carry propagation logic
    assign cout = c[32];
endmodule