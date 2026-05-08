module TopModule(
    input [7:0] in, 
    output [2:0] pos
);

// Step 1: Define the module and its interface
// The module name is TopModule with input in (8 bits) and output pos (3 bits)

// Step 2: Determine the priority encoding logic
// The priority encoder should report the first (least significant) bit in the input vector that is 1

// Step 3: Implement the priority encoding logic
// Use a series of conditional statements to check each bit of the input vector from least significant to most significant
always @(*) begin
    // Check each bit of the input vector from least significant to most significant
    if (in[0] == 1'b1) begin
        // If bit 0 is 1, output 0
        pos = 3'd0;
    end else if (in[1] == 1'b1) begin
        // If bit 1 is 1, output 1
        pos = 3'd1;
    end else if (in[2] == 1'b1) begin
        // If bit 2 is 1, output 2
        pos = 3'd2;
    end else if (in[3] == 1'b1) begin
        // If bit 3 is 1, output 3
        pos = 3'd3;
    end else if (in[4] == 1'b1) begin
        // If bit 4 is 1, output 4
        pos = 3'd4;
    end else if (in[5] == 1'b1) begin
        // If bit 5 is 1, output 5
        pos = 3'd5;
    end else if (in[6] == 1'b1) begin
        // If bit 6 is 1, output 6
        pos = 3'd6;
    end else if (in[7] == 1'b1) begin
        // If bit 7 is 1, output 7
        pos = 3'd7;
    end else begin
        // If no bits are 1, output 0
        pos = 3'd0;
    end
end

// Step 4: Handle the case where the input vector has no bits that are high
// This is already handled in the else clause of the if-else statement

// Step 5: Implement the output logic
// The output logic is already implemented in the always block above

// Step 6: Consider using a more efficient implementation
// For simplicity, a series of conditional statements is used in this implementation

endmodule