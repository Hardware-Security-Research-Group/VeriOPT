module TopModule(
    input [99:0] in,           // Step 2: Define the input port as a 100-bit wide vector
    output out_and,            // Step 2: Define the output port for AND operation
    output out_or,             // Step 2: Define the output port for OR operation
    output out_xor             // Step 2: Define the output port for XOR operation
);

// Step 3: Implement the logic for each operation

// Sub-step 3a: AND Operation
// Perform a reduction AND operation across the 100-bit input vector
assign out_and = &in;

// Sub-step 3b: OR Operation
// Perform a reduction OR operation across the 100-bit input vector
assign out_or = |in;

// Sub-step 3c: XOR Operation
// Perform a reduction XOR operation across the 100-bit input vector
assign out_xor = ^in;

endmodule // Step 4: End module definition