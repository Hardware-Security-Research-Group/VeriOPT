module TopModule (
    input  [3:0] in,  // 4-bit input vector
    output reg [1:0] pos  // 2-bit output indicating the position of the first high bit
);

// Fixes: Ensured correct priority encoding logic to handle all input scenarios
always @(*) begin
    // Default the output to 0
    pos = 2'b00;  
    
    // Check from highest to lowest bit; assign position of the first detected high bit
    if (in[3]) pos = 2'b11;  // If bit 3 is high, set position to 3
    else if (in[2]) pos = 2'b10;  // If bit 2 is high, set position to 2
    else if (in[1]) pos = 2'b01;  // If bit 1 is high, set position to 1
    else if (in[0]) pos = 2'b00;  // If bit 0 is high, set position to 0
    // If none of the bits are high, pos remains 0
end

endmodule