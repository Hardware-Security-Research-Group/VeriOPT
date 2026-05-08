module TopModule(
    // Step 3: Declare the module 'TopModule' with the correct interface
    input [7:0] in,  // 8-bit input
    output parity    // 1-bit output
);

    // Step 1: Compute the parity bit by XORing all 8 bits of the input
    // We can use the XOR reduction operator (^) in Verilog to compute the parity bit
    assign parity = ^in;  // Step 2: Assign the computed parity bit to the output 'parity'

    // No need for any additional logic or modules for this simple parity computation

endmodule