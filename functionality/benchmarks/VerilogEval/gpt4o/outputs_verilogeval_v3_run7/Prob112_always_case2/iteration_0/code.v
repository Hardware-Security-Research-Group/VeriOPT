module TopModule (
    input  [3:0] in,  // 4-bit input vector
    output [1:0] pos  // 2-bit output indicating the position of the first high bit
);

// Step 2 & 3: Implement Priority Encoding Logic and Output Assignment
// Check each bit of the input vector 'in' and assign the position to 'pos'
assign pos = (in[3]) ? 2'b11 :  // If bit 3 is high, position is 3
             (in[2]) ? 2'b10 :  // Else if bit 2 is high, position is 2
             (in[1]) ? 2'b01 :  // Else if bit 1 is high, position is 1
             (in[0]) ? 2'b00 :  // Else if bit 0 is high, position is 0
                        2'b00;  // If none are high, default to position 0

endmodule