// Step 1: Understand the Karnaugh map and define the module
module TopModule(
    input a,
    input b,
    input c,
    output out
);

// Step 2: Identify the minterms
wire a_bar; // not a
wire b_bar; // not b
wire c_bar; // not c

// Step 3: Simplify the minterms
// out = a'c + ab + bc

// Step 4: Implement the logic
assign a_bar = ~a; // not a
assign b_bar = ~b; // not b
assign c_bar = ~c; // not c

wire a_and_b; // a and b
wire b_and_c; // b and c
wire a_bar_and_c; // not a and c

assign a_and_b = a & b; // a and b
assign b_and_c = b & c; // b and c
assign a_bar_and_c = a_bar & c; // not a and c

// Step 5: Write the final output equation
assign out = a_bar_and_c | a_and_b | b_and_c;

endmodule