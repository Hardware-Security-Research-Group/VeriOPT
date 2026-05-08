module TopModule(
    input [2:0] a,          // Step 1: Declare input 'a' with 3 bits
    input [2:0] b,          // Step 1: Declare input 'b' with 3 bits
    output [2:0] out_or_bitwise, // Step 1: Declare output 'out_or_bitwise' with 3 bits
    output out_or_logical,  // Step 1: Declare output 'out_or_logical' with 1 bit
    output [5:0] out_not    // Step 1: Declare output 'out_not' with 6 bits
);

// Step 2: Bitwise OR operation between 'a' and 'b'
assign out_or_bitwise = a | b;

// Step 3: Logical OR operation between 'a' and 'b'
assign out_or_logical = |a || |b;

// Step 4: Bitwise NOT operation
// Step 4a: Assign NOT of 'b' to the upper half of 'out_not' (bits [5:3])
assign out_not[5:3] = ~b;
// Step 4b: Assign NOT of 'a' to the lower half of 'out_not' (bits [2:0])
assign out_not[2:0] = ~a;

endmodule