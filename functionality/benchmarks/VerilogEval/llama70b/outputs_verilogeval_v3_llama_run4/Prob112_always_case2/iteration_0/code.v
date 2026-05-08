module TopModule(
    input [3:0] in,
    output [1:0] pos
);

// Step 1: Declare the module (already done above)

// Step 2: Priority Encoder Logic
// Check each bit of the input vector from most significant bit (MSB) to least significant bit (LSB)
// If a 1 bit is found, output its position (0-indexed)
always @(*) begin
    // Step 3: Handle the case where no input bits are high
    // If none of the input bits are high (i.e., input is zero), output zero
    if (in == 4'b0000) begin
        pos = 2'b00;
    end else begin
        // Step 4: Assign output based on the position of the first 1 bit found
        // Check each bit of the input vector from most significant bit (MSB) to least significant bit (LSB)
        if (in[3] == 1'b1) begin
            pos = 2'b11; // MSB position is 3
        end else if (in[2] == 1'b1) begin
            pos = 2'b10; // position is 2
        end else if (in[1] == 1'b1) begin
            pos = 2'b01; // position is 1
        end else begin
            pos = 2'b00; // position is 0
        end
    end
end

// Step 5: Use Verilog syntax (already done above)

endmodule