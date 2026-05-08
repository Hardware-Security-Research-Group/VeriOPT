// Step 2: Define the full adder module
module FullAdder(
    input a, 
    input b, 
    input cin, 
    output s, 
    output cout
);
    // Step 2: Define the full adder logic
    assign s = a ^ b ^ cin; // calculate the sum
    assign cout = (a & b) | (a & cin) | (b & cin); // calculate the carry-out
endmodule

// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input [3:0] x, 
    input [3:0] y, 
    output [4:0] sum
);
    // Step 3: Instantiate four full adder modules
    wire carry_out_0, carry_out_1, carry_out_2; // carry signals
    wire [3:0] sum_signals; // sum signals

    // Step 3: Instantiate the least significant full adder
    // This full adder performs the addition of the least significant bits of x and y
    // with no carry-in (since it's the least significant bit)
    FullAdder fa0(x[0], y[0], 1'b0, sum_signals[0], carry_out_0); // least significant bit

    // Step 3: Instantiate the second least significant full adder
    // This full adder performs the addition of the second least significant bits of x and y
    // and the carry-out of the least significant full adder
    FullAdder fa1(x[1], y[1], carry_out_0, sum_signals[1], carry_out_1);

    // Step 3: Instantiate the second most significant full adder
    // This full adder performs the addition of the second most significant bits of x and y
    // and the carry-out of the second least significant full adder
    FullAdder fa2(x[2], y[2], carry_out_1, sum_signals[2], carry_out_2);

    // Step 3: Instantiate the most significant full adder
    // This full adder performs the addition of the most significant bits of x and y
    // and the carry-out of the second most significant full adder
    FullAdder fa3(x[3], y[3], carry_out_2, sum_signals[3], sum[4]); // most significant bit (overflow)

    // Step 4: Calculate the sum output
    // The sum output is calculated by concatenating the sum signals of the four full adders
    // The sum output is a 5-bit signal, where the most significant bit is the overflow
    assign sum[3:0] = sum_signals; // assign the sum signals to the output

    // Step 5: Assign the sum output to the output port
    // The sum output is already assigned to the output port sum in the previous step
    // No additional assignment is needed
endmodule