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
    // Declare c as a 32-bit wire, starting from index 0, to handle the carry signal for the first bit correctly
    wire [31:0] c; 
    // Assign cin to the first bit of c
    assign c[0] = cin; 
    // Instantiate the first full adder unit
    full_adder fa0(a[0], b[0], c[0], sum[0], c[1]);
    // Connect the inputs and outputs of the full adder units
    // Change the loop condition to i < 31 to avoid out of range error
    for (genvar i = 1; i < 31; i++) begin
        // Instantiate the remaining full adder units
        full_adder fai(a[i], b[i], c[i], sum[i], c[i+1]);
    end
    // Instantiate the last full adder unit and assign its cout to the output cout
    // Assign cout to the last bit of c, which is at index 31
    full_adder fa31(a[31], b[31], c[31], sum[31], cout); 
    // Define the carry propagation logic
    // No need for explicit assignment, the cout of the last full adder unit is already assigned to the output cout
endmodule