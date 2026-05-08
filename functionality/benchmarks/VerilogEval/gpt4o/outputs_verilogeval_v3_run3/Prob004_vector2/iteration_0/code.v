module TopModule (
    input  [31:0] in,  // Step 1b: Declare the 32-bit input port 'in'
    output [31:0] out  // Step 1c: Declare the 32-bit output port 'out'
);

    // Step 2: Reverse Byte Order Logic
    // Step 2a: Split the 32-bit input vector into 8-bit segments
    wire [7:0] byte0 = in[7:0];    // Least significant byte
    wire [7:0] byte1 = in[15:8];   // Second least significant byte
    wire [7:0] byte2 = in[23:16];  // Second most significant byte
    wire [7:0] byte3 = in[31:24];  // Most significant byte

    // Step 2b and 2c: Reorder bytes and assign to output 'out'
    assign out = {byte0, byte1, byte2, byte3};  // Reversing the byte order

endmodule