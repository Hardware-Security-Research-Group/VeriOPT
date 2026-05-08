module TopModule (
    input  [3:0] in,  // 4-bit input vector
    output reg [1:0] pos  // 2-bit output indicating the position of the first high bit
);

// Fixes: Implemented an always block with if-else conditions to ensure the correct prioritization of higher indexed bits
always @(*) begin
    // Default to 0
    pos = 2'b00;  
    
    // Check from highest to lowest bit; highest priority first
    if (in[3]) pos = 2'b11;  // If bit 3 is high, set position to 3
    else if (in[2]) pos = 2'b10;  // If bit 2 is high, set position to 2
    else if (in[1]) pos = 2'b01;  // If bit 1 is high, set position to 1
    else if (in[0]) pos = 2'b00;  // If bit 0 is high, set position to 0
end

endmodule