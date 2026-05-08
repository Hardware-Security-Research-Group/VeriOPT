module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output representing the position of the first '1'
);

// Step 2: Implement the Priority Encoding Logic
always @(*) begin
    // Default output when no '1' is found
    pos = 2'b00; // Step 3: Default Output

    // Check each bit from highest to lowest
    if (in[3] == 1'b1) begin
        pos = 2'b11; // If in[3] is '1', set pos to 3
    end else if (in[2] == 1'b1) begin
        pos = 2'b10; // If in[2] is '1', set pos to 2
    end else if (in[1] == 1'b1) begin
        pos = 2'b01; // If in[1] is '1', set pos to 1
    end else if (in[0] == 1'b1) begin
        pos = 2'b00; // If in[0] is '1', set pos to 0
    end
    // If no bits are '1', pos remains 2'b00
end

endmodule