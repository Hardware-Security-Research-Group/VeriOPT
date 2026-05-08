module TopModule (
    input [7:0] in,    // 8-bit input vector
    output reg [2:0] pos  // 3-bit output for the position of the first high bit
);

// Step 2: Priority Encoding Logic
always @(*) begin
    // Initialize the output to 0
    pos = 3'd0;

    // Check each bit from LSB to MSB to find the first high bit
    if (in[0]) 
        pos = 3'd0;
    else if (in[1]) 
        pos = 3'd1;
    else if (in[2]) 
        pos = 3'd2;
    else if (in[3]) 
        pos = 3'd3;
    else if (in[4]) 
        pos = 3'd4;
    else if (in[5]) 
        pos = 3'd5;
    else if (in[6]) 
        pos = 3'd6;
    else if (in[7]) 
        pos = 3'd7;
    // Step 4: Edge Cases
    // If no bits are high, pos remains 0
end

endmodule