module TopModule(
    input [3:0] in,
    // Fix: Change the output port type from 'wire' to 'reg' to make it a valid l-value
    output reg [1:0] pos
);

// Step 1: Declare the module (already done above)

// Step 2: Priority Encoder Logic
// Check each bit of the input vector from most significant bit (MSB) to least significant bit (LSB)
// If a 1 bit is found, output its position (0-indexed)
always @(*) begin
    // Step 3: Handle the case where no input bits are high
    // If none of the input bits are high (i.e., input is zero), output zero
    // Fix: Simplify the priority encoder logic using a case statement
    case (1'b1)
        in[3]: pos = 2'b11; // MSB position is 3
        in[2]: pos = 2'b10; // position is 2
        in[1]: pos = 2'b01; // position is 1
        in[0]: pos = 2'b00; // position is 0
        default: pos = 2'b00; // default case when no input bits are high
    endcase
end

// Step 4: Assign output based on the position of the first 1 bit found
// This is already handled in the case statement above

// Step 5: Use Verilog syntax (already done above)

endmodule