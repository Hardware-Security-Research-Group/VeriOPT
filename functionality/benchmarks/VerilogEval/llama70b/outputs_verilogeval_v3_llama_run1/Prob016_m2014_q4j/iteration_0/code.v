// Define a full adder module
module full_adder(
    input a, 
    input b, 
    input cin, 
    output sum, 
    output cout
);
    // Implement the full adder logic using basic logic gates (AND, OR, XOR)
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Define the TopModule
module TopModule(
    input [3:0] x, 
    input [3:0] y, 
    output [4:0] sum
);
    // Step 1: Define the module and its ports (already done above)
    
    // Step 2: Implement the 4-bit adder using full adders
    wire c0, c1, c2, c3;  // carry signals
    full_adder fa0(x[0], y[0], 1'b0, sum[0], c0);  // least significant bit
    full_adder fa1(x[1], y[1], c0, sum[1], c1);
    full_adder fa2(x[2], y[2], c1, sum[2], c2);
    full_adder fa3(x[3], y[3], c2, sum[3], c3);  // most significant bit
    
    // Step 3: Handle the overflow bit
    assign sum[4] = c3;  // overflow bit
    
    // Step 4: Assign the sum output (already done above)
    
    // Step 5: Define the full adder module (already done above)
endmodule