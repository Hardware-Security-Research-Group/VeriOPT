module TopModule(
    input [3:0] in,  // 4-bit input vector
    output reg [1:0] pos  // 2-bit output vector
);

// Fix: Implement the priority encoder logic using a simple if-else statement
always @(*) begin
    // Fix: Check the most significant bit first
    if (in[3]) pos = 2'b11;  // Most significant bit
    // Fix: Check the remaining bits in descending order of significance
    else if (in[2]) pos = 2'b10;
    else if (in[1]) pos = 2'b01;
    else if (in[0]) pos = 2'b00;  // Least significant bit
    // Fix: Assign the default value of 2'b00 if no bits are set
    else pos = 2'b00;
end

endmodule