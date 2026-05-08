module TopModule(
    input [7:0] in,
    output reg [2:0] pos
);

// Step 1: Declare the module and its ports
// The module name is TopModule, input port 'in' is 8 bits, and output port 'pos' is 3 bits

// Step 2: Determine the priority encoding logic
// The priority encoder should report the first (least significant) bit in the input vector that is 1

// Step 3: Implement the priority encoding logic
always @(*) begin
    // Check each bit of the input vector from least significant to most significant
    // If a bit is found to be 1, output the corresponding position (0-7) as a 3-bit binary number
    if (in[0] == 1) begin
        // If the least significant bit is 1, output 0
        pos = 3'd0;
    end else if (in[1] == 1) begin
        // If the second least significant bit is 1, output 1
        pos = 3'd1;
    end else if (in[2] == 1) begin
        // If the third least significant bit is 1, output 2
        pos = 3'd2;
    end else if (in[3] == 1) begin
        // If the fourth least significant bit is 1, output 3
        pos = 3'd3;
    end else if (in[4] == 1) begin
        // If the fifth least significant bit is 1, output 4
        pos = 3'd4;
    end else if (in[5] == 1) begin
        // If the sixth least significant bit is 1, output 5
        pos = 3'd5;
    end else if (in[6] == 1) begin
        // If the seventh least significant bit is 1, output 6
        pos = 3'd6;
    end else if (in[7] == 1) begin
        // If the most significant bit is 1, output 7
        pos = 3'd7;
    end else begin
        // Step 4: Handle the case where the input vector has no bits that are high
        // If no bits are found to be 1, output 0
        pos = 3'd0;
    end
end

// Step 5: Assign the output value
// The output value is already assigned in the above always block

endmodule