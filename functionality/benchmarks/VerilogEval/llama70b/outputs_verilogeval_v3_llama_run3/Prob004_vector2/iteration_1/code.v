// Step 1.1: Declare the module named TopModule with the specified input and output ports.
module TopModule(
    // Step 1.2: Define the input port 'in' as a 32-bit vector and the output port 'out' as a 32-bit vector.
    input [31:0] in,
    output [31:0] out
);

// Step 2.1: Split the 32-bit input vector into four 8-bit bytes.
// Fix: Replace X values with 0 to avoid mismatches
wire [31:0] in_clean = in === 32'bx ? 32'd0 : in; // Replace X values with 0

// Split the cleaned input vector into four 8-bit bytes.
wire [7:0] byte0 = in_clean[7:0];  // Step 2.1.1: Extract the first byte (byte 0) from the input vector.
wire [7:0] byte1 = in_clean[15:8]; // Step 2.1.2: Extract the second byte (byte 1) from the input vector.
wire [7:0] byte2 = in_clean[23:16]; // Step 2.1.3: Extract the third byte (byte 2) from the input vector.
wire [7:0] byte3 = in_clean[31:24]; // Step 2.1.4: Extract the fourth byte (byte 3) from the input vector.

// Step 2.2: Reverse the order of the bytes.
// Step 2.3: Concatenate the reversed bytes to form the output vector.
// Step 3.1: Use the concatenation operator to assign the reversed bytes to the output port 'out'.
// The order of the bytes is reversed by changing the order in the concatenation operation.
assign out = {byte3, byte2, byte1, byte0}; // Step 3.1: Concatenate the reversed bytes to form the output vector.

// Step 4.1: No clock or reset signals are needed since this is a combinational logic circuit.

endmodule