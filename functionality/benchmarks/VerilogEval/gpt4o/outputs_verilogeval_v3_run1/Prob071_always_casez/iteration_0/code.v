module TopModule (
    input [7:0] in,     // 8-bit input
    output reg [2:0] pos // 3-bit output to represent position
);

// Step 3: Implement Priority Encoder Logic
always @(*) begin
    // Step 4: Default condition: If no '1' is found, pos is set to 3'b000
    pos = 3'b000; 
    
    // Checking each bit from LSB to MSB
    // Step 5: Use a case or if-else structure to evaluate each bit
    case (1'b1)
        in[0]: pos = 3'd0; // If bit 0 is '1', set pos to 0
        in[1]: pos = 3'd1; // If bit 1 is '1', set pos to 1
        in[2]: pos = 3'd2; // If bit 2 is '1', set pos to 2
        in[3]: pos = 3'd3; // If bit 3 is '1', set pos to 3
        in[4]: pos = 3'd4; // If bit 4 is '1', set pos to 4
        in[5]: pos = 3'd5; // If bit 5 is '1', set pos to 5
        in[6]: pos = 3'd6; // If bit 6 is '1', set pos to 6
        in[7]: pos = 3'd7; // If bit 7 is '1', set pos to 7
        default: pos = 3'b000; // Default case, although covered by initial assignment
    endcase
end

endmodule