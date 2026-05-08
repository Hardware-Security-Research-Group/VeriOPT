// Step 1: Define the module TopModule with input x and output f
module TopModule(
    input [3:0] x,  // input x (4 bits)
    output f       // output f (1 bit)
);

// Step 2: Identify the minterms from the Karnaugh map
// Minterm 1: x[2]x[3] = 00, x[0]x[1] = 00
// Minterm 2: x[2]x[3] = 11, x[0]x[1] = 00
// Minterm 3: x[2]x[3] = 11, x[0]x[1] = 01
// Minterm 4: x[2]x[3] = 11, x[0]x[1] = 11
// Minterm 5: x[2]x[3] = 10, x[0]x[1] = 00
// Minterm 6: x[2]x[3] = 10, x[0]x[1] = 10

// Step 3: Implement the logic for each minterm
// Minterm 1: ~x[2] & ~x[3] & ~x[0] & ~x[1]
// Minterm 2: x[2] & x[3] & ~x[0] & ~x[1]
// Minterm 3: x[2] & x[3] & ~x[0] & x[1]
// Minterm 4: x[2] & x[3] & x[0] & x[1]
// Minterm 5: x[2] & ~x[3] & ~x[0] & ~x[1]
// Minterm 6: x[2] & ~x[3] & x[0] & x[1]

// Step 4: Combine the minterms using OR gates
assign f = (~x[2] & ~x[3] & ~x[0] & ~x[1]) | 
           (x[2] & x[3] & ~x[0] & ~x[1]) | 
           (x[2] & x[3] & ~x[0] & x[1]) | 
           (x[2] & x[3] & x[0] & x[1]) | 
           (x[2] & ~x[3] & ~x[0] & ~x[1]) | 
           (x[2] & ~x[3] & x[0] & x[1]);

endmodule