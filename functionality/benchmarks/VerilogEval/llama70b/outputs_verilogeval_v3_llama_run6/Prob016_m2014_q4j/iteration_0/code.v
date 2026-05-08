// Implementation of a full adder
module full_adder(a, b, cin, sum, cout);
    input a, b, cin;
    output sum, cout;
    
    // Step 2: Implement the full adder logic
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Implementation of the TopModule
module TopModule(
    input [3:0] x, 
    input [3:0] y, 
    output [4:0] sum
);

    // Step 1: Declare the module and its ports
    // Already done in the module declaration

    // Step 3: Connect the full adders
    wire c0, c1, c2, c3;
    wire [3:0] x_bits, y_bits;
    assign x_bits = x;
    assign y_bits = y;

    // Create full adders for each bit position
    full_adder fa0(x_bits[0], y_bits[0], 1'b0, sum[0], c0);
    full_adder fa1(x_bits[1], y_bits[1], c0, sum[1], c1);
    full_adder fa2(x_bits[2], y_bits[2], c1, sum[2], c2);
    full_adder fa3(x_bits[3], y_bits[3], c2, sum[3], c3);

    // Step 4: Handle the overflow
    // The most significant bit of the sum output will be the overflow bit
    assign sum[4] = c3;

    // Step 5: Assign the output
    // Already done in the assign statements above
endmodule