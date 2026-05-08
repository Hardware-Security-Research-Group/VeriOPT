// Step 1: Declare the module TopModule with the specified interface
module TopModule (
    // Declare the input port in as an 8-bit vector
    input [7:0] in,
    // Declare the output port parity as a 1-bit signal
    output parity
);
    // Step 2: Compute the parity bit using the XOR operation
    // Step 3: Implement the XOR operation using a loop or bitwise operations
    // Here, we use bitwise operations to compute the XOR of all 8 bits in a single statement
    // Step 4: Assign the computed parity bit to the output port
    assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];
    // Alternative implementation using a loop (not used here, but shown for completeness)
    // reg temp;
    // always @(*) begin
    //     temp = 1'b0;
    //     for (int i = 0; i < 8; i = i + 1) begin
    //         temp = temp ^ in[i];
    //     end
    //     parity = temp;
    // end
endmodule