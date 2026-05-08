module TopModule(
    input [3:0] in,
    output reg [1:0] pos
);

// Step 1: Declare the module (already done above)

// Step 2: Priority Encoder Logic
// Check each bit of the input vector from most significant bit (MSB) to least significant bit (LSB)
// If a 1 bit is found, output its position (0-indexed)
always @(*) begin
    // Step 3: Handle the case where no input bits are high
    // If none of the input bits are high (i.e., input is zero), output zero
    if (in == 4'b0000) begin
        // Fix: Output 0 when no input bits are high
        pos = 2'b00;
    end else begin
        // Step 4: Assign output based on the position of the first 1 bit found
        // Fix: Use if-else statements to check each bit of the input from MSB to LSB
        if (in[3] == 1'b1) begin
            // Fix: Output position 3 when MSB is 1
            pos = 2'b11;
        end else if (in[2] == 1'b1) begin
            // Fix: Output position 2 when second bit is 1
            pos = 2'b10;
        end else if (in[1] == 1'b1) begin
            // Fix: Output position 1 when third bit is 1
            pos = 2'b01;
        end else begin
            // Fix: Output position 0 when LSB is 1
            pos = 2'b00;
        end
    end
end

// Step 5: Use Verilog syntax (already done above)

endmodule