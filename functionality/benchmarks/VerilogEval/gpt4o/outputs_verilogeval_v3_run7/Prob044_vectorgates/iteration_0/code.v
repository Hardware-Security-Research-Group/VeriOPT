module TopModule (
    input [2:0] a,   // Step 1: Declare the module with input port 'a' (3 bits)
    input [2:0] b,   // Step 1: Declare the module with input port 'b' (3 bits)
    output [2:0] out_or_bitwise, // Step 1: Declare the output port for bitwise OR (3 bits)
    output out_or_logical,       // Step 1: Declare the output port for logical OR (1 bit)
    output [5:0] out_not         // Step 1: Declare the output port for NOT operation (6 bits)
);

    // Step 2: Compute the bitwise OR of inputs 'a' and 'b'
    assign out_or_bitwise = a | b;

    // Step 3: Compute the logical OR of inputs 'a' and 'b'
    // Logical OR is true if any bit in 'a' or 'b' is 1
    assign out_or_logical = |a || |b;

    // Step 4: Compute the NOT of inputs 'a' and 'b'
    // Place the inverse of 'b' in the upper half of 'out_not' (bits [5:3])
    // Place the inverse of 'a' in the lower half of 'out_not' (bits [2:0])
    assign out_not = {~b, ~a};

endmodule