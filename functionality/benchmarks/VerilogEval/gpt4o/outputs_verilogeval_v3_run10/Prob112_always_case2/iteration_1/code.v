module TopModule (
    input [3:0] in,    // 4-bit input
    output reg [1:0] pos // 2-bit output for position
);

// Fix: Implementing priority encoding using if-else statements for proper bit priority checking
always @(*) begin
    // Check if the highest priority bit (in[3]) is high
    if (in[3])
        pos = 2'd3; // Assign position 3 if bit 3 is high
    // Check if the second highest priority bit (in[2]) is high
    else if (in[2])
        pos = 2'd2; // Assign position 2 if bit 2 is high
    // Check if the third highest priority bit (in[1]) is high
    else if (in[1])
        pos = 2'd1; // Assign position 1 if bit 1 is high
    // Check if the lowest priority bit (in[0]) is high
    else if (in[0])
        pos = 2'd0; // Assign position 0 if bit 0 is high
    // Default case when none of the bits are high
    else
        pos = 2'd0; // Output 0 if all bits are zero
end

endmodule