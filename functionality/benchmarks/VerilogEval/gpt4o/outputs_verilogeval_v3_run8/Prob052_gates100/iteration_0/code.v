module TopModule(
    input [99:0] in,     // Step 2: Define a 100-bit input vector named 'in'
    output out_and,      // Step 2: Define a 1-bit output named 'out_and'
    output out_or,       // Step 2: Define a 1-bit output named 'out_or'
    output out_xor       // Step 2: Define a 1-bit output named 'out_xor'
);

// Step 3: Compute the 'out_and' output by applying a 100-input AND operation
assign out_and = &in;

// Step 4: Compute the 'out_or' output by applying a 100-input OR operation
assign out_or = |in;

// Step 5: Compute the 'out_xor' output by applying a 100-input XOR operation
assign out_xor = ^in;

endmodule