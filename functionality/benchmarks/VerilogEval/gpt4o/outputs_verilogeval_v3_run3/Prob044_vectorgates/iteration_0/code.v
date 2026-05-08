module TopModule(
    input [2:0] a,          // 3-bit input vector a
    input [2:0] b,          // 3-bit input vector b
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR
    output out_or_logical,  // 1-bit output for logical OR
    output [5:0] out_not    // 6-bit output for NOT operation
);

// Step 2: Bitwise OR Operation
// Compute bitwise OR of inputs a and b
assign out_or_bitwise = a | b;

// Step 3: Logical OR Operation
// Compute logical OR of inputs a and b
assign out_or_logical = |a || |b;

// Step 4: NOT Operation
// Compute bitwise NOT of input a and assign to lower half of out_not
// Compute bitwise NOT of input b and assign to upper half of out_not
assign out_not = {~b, ~a};

endmodule