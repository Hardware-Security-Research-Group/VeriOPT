// Step 6: Define a full adder module
module full_adder(
    input a, 
    input b, 
    input cin, 
    output sum, 
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 1: Module Declaration
module TopModule(
    input [3:0] x, 
    input [3:0] y, 
    output [4:0] sum
);

// Step 2: Internal Wiring and Signals
wire c0, c1, c2, c3; // Declare internal wires for carry signals

// Step 3 & 4: Full Adder Instantiation and Connection
full_adder fa0(x[0], y[0], 1'b0, sum[0], c0); // Instantiate full adder for least significant bit
full_adder fa1(x[1], y[1], c0, sum[1], c1); // Connect carry output to next full adder
full_adder fa2(x[2], y[2], c1, sum[2], c2);
full_adder fa3(x[3], y[3], c2, sum[3], c3);

// Step 5: Output Assignment
assign sum[4] = c3; // Assign overflow bit to most significant bit of sum

endmodule