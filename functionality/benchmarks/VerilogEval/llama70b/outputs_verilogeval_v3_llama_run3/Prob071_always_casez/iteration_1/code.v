module TopModule(
    input [7:0] in,
    output reg [2:0] pos // Changed output type to reg
);

// Step 1: Priority Encoder Logic
// We will use a series of if-else statements to check each bit of the input vector
// from least significant to most significant

// Step 2: Bit Checking
// We start checking from the least significant bit (bit 0) and move towards the most significant bit (bit 7)
always @(*) begin
    // Step 3: Output Generation
    // Once the first 1 bit is found, the output should be generated accordingly
    if (in[0] == 1'b1) begin
        // The first 1 bit is found at position 0
        pos = 3'd0; // Assigning value to pos, which is now a reg
    end else if (in[1] == 1'b1) begin
        // The first 1 bit is found at position 1
        pos = 3'd1; // Assigning value to pos, which is now a reg
    end else if (in[2] == 1'b1) begin
        // The first 1 bit is found at position 2
        pos = 3'd2; // Assigning value to pos, which is now a reg
    end else if (in[3] == 1'b1) begin
        // The first 1 bit is found at position 3
        pos = 3'd3; // Assigning value to pos, which is now a reg
    end else if (in[4] == 1'b1) begin
        // The first 1 bit is found at position 4
        pos = 3'd4; // Assigning value to pos, which is now a reg
    end else if (in[5] == 1'b1) begin
        // The first 1 bit is found at position 5
        pos = 3'd5; // Assigning value to pos, which is now a reg
    end else if (in[6] == 1'b1) begin
        // The first 1 bit is found at position 6
        pos = 3'd6; // Assigning value to pos, which is now a reg
    end else if (in[7] == 1'b1) begin
        // The first 1 bit is found at position 7
        pos = 3'd7; // Assigning value to pos, which is now a reg
    end else begin
        // Step 4: Handling No 1 Bits
        // If no 1 bits are found in the input vector, the output should be 0
        pos = 3'd0; // Assigning value to pos, which is now a reg
    end
end

// Step 5: Module Instantiation
// The module is already named 'TopModule' and has the specified input and output ports
// Fix: Changed output type to reg to allow assignment
// Fix: Assigning values to pos, which is now a reg

endmodule