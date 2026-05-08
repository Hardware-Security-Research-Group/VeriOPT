// Step 1: Declare the module and its ports
module TopModule(
    input [3:0] in, // 4-bit input port
    output [1:0] pos // 2-bit output port
);

// Step 2 & 3: Implement the priority encoder logic
// Check each input bit from most significant to least significant, and output the position of the first 1 bit found
always @(*) begin
    // Step 4: Handle the case where no input bits are high
    if (in == 4'b0000) begin
        // If all input bits are zero, output zero
        pos = 2'b00;
    end else if (in[3] == 1'b1) begin
        // If the most significant bit is 1, output 4
        pos = 2'b10;
    end else if (in[2] == 1'b1) begin
        // If the second most significant bit is 1, output 3
        pos = 2'b11;
    end else if (in[1] == 1'b1) begin
        // If the third most significant bit is 1, output 2
        pos = 2'b10;
    end else begin
        // If the least significant bit is 1, output 1
        pos = 2'b01;
    end
end

endmodule