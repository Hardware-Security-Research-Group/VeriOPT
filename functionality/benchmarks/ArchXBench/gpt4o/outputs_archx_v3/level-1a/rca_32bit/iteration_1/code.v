// Define the full adder unit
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

// Define the 32-bit Ripple Carry Adder module
module rca_32bit(
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);
    // Instantiate 32 full adder units
    wire [31:1] c; // Declare c as a 31-bit wire, starting from index 1
    assign c[1] = cin; // Assign cin to the first bit of c
    full_adder fa0(a[0], b[0], cin, sum[0], c[1]); // Instantiate the first full adder unit
    // Connect the inputs and outputs of the full adder units
    for (genvar i = 1; i < 31; i++) begin
        // Instantiate the remaining full adder units
        full_adder fai(a[i], b[i], c[i], sum[i], c[i+1]);
    end
    full_adder fa31(a[31], b[31], c[31], sum[31], cout); // Instantiate the last full adder unit and assign its cout to the output cout
    // Define the carry propagation logic
    // No need for explicit assignment, the cout of the last full adder unit is already assigned to the output cout
endmodule