// Step 1: Define the full adder module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Step 2: Implement the full adder logic
    // Calculate the sum and carry-out
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 3: Define the 8-bit adder module
module adder_8bit(
    input [7:0] a,  // Step 4: Declare the input ports
    input [7:0] b,
    input cin,
    output [7:0] sum,  // Step 5: Declare the output ports
    output cout
);

    // Step 6: Declare internal wires for carry signals
    wire c1, c2, c3, c4, c5, c6, c7;

    // Step 7: Instantiate the full adder modules for each bit position
    // Using the full adder module defined earlier
    full_adder fa0(a[0], b[0], cin, sum[0], c1);  // Step 8: Connect the inputs and carry signals
    full_adder fa1(a[1], b[1], c1, sum[1], c2);
    full_adder fa2(a[2], b[2], c2, sum[2], c3);
    full_adder fa3(a[3], b[3], c3, sum[3], c4);
    full_adder fa4(a[4], b[4], c4, sum[4], c5);
    full_adder fa5(a[5], b[5], c5, sum[5], c6);
    full_adder fa6(a[6], b[6], c6, sum[6], c7);
    full_adder fa7(a[7], b[7], c7, sum[7], cout);  // Step 9: Assign the final carry-out to the cout output
endmodule