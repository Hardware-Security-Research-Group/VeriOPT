module TopModule(
    input  [31:0] in,  // step1: Declare the input port
    output [31:0] out  // step1: Declare the output port
);

// step2: Divide the 32-bit input into 4 bytes
wire [7:0] byte3;  // in[31:24]
wire [7:0] byte2;  // in[23:16]
wire [7:0] byte1;  // in[15:8]
wire [7:0] byte0;  // in[7:0]

// step3: Assign the bytes
assign byte3 = in[31:24];  // Extract the most significant byte
assign byte2 = in[23:16];  // Extract the second most significant byte
assign byte1 = in[15:8];   // Extract the third most significant byte
assign byte0 = in[7:0];   // Extract the least significant byte

// step4: Reverse the order of the bytes
// step5: Use bit-slicing and concatenation to form the output
assign out = {byte0, byte1, byte2, byte3};  // Concatenate the bytes in reverse order

endmodule