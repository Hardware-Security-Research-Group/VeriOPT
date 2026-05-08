// Step 1: Define the module interface
module TopModule(
    input [7:0] in,
    output [2:0] pos
);

// Step 2: Determine the priority encoder logic
// We will use a combination of conditional statements and bitwise operations
// to implement the priority encoder logic

// Step 3: Handle the case where no bits are high
// If the input vector has no bits that are high, the output should report zero
reg [2:0] pos_temp;
always @(in) begin
    // Step 4: Implement the priority encoder logic
    // We will check each bit in the input vector from least significant to most significant
    // and report the position of the first bit that is 1
    if (in[0] == 1'b1) begin
        // If the least significant bit is 1, report its position (0)
        pos_temp = 3'd0;
    end else if (in[1] == 1'b1) begin
        // If the second least significant bit is 1, report its position (1)
        pos_temp = 3'd1;
    end else if (in[2] == 1'b1) begin
        // If the third least significant bit is 1, report its position (2)
        pos_temp = 3'd2;
    end else if (in[3] == 1'b1) begin
        // If the fourth least significant bit is 1, report its position (3)
        pos_temp = 3'd3;
    end else if (in[4] == 1'b1) begin
        // If the fifth least significant bit is 1, report its position (4)
        pos_temp = 3'd4;
    end else if (in[5] == 1'b1) begin
        // If the sixth least significant bit is 1, report its position (5)
        pos_temp = 3'd5;
    end else if (in[6] == 1'b1) begin
        // If the seventh least significant bit is 1, report its position (6)
        pos_temp = 3'd6;
    end else if (in[7] == 1'b1) begin
        // If the most significant bit is 1, report its position (7)
        pos_temp = 3'd7;
    end else begin
        // If no bits are 1, report zero
        pos_temp = 3'd0;
    end

    // Step 5: Assign the output
    pos = pos_temp;
end

endmodule