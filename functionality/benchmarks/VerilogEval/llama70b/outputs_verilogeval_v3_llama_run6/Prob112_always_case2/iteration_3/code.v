// Step 1: Declare the module and its ports
module TopModule(
    input [3:0] in, // 4-bit input port
    output reg [1:0] pos // 2-bit output port
);

// Step 2 & 3: Implement the priority encoder logic
// Check each input bit from most significant to least significant, and output the position of the first 1 bit found
// Fix: Use a case statement to correctly handle the cases where multiple bits are set to 1
always @(*) begin
    case (1'b1)
        in[3]: // Fix: If the most significant bit is 1, output 3
            pos = 2'b11;
        in[2]: // Fix: If the second most significant bit is 1, output 2
            pos = 2'b10;
        in[1]: // Fix: If the third most significant bit is 1, output 1
            pos = 2'b01;
        in[0]: // Fix: If the least significant bit is 1, output 0
            pos = 2'b00;
        default: // Fix: If no bits are 1, output 0
            pos = 2'b00;
    endcase
end

endmodule