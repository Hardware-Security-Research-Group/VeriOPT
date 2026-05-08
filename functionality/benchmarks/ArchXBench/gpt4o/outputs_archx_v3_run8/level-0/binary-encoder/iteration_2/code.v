module binary_encoder_8to3 (
    input  [7:0] in,   // One-hot 8-bit input
    output reg [2:0] out // 3-bit binary output
);

// Step 1: Module Declaration
// Already declared above with input and output

// Step 2: Input Validation and Combinational Logic
always @(*) begin
    // Step 3: Fix - Check for X states in the input
    if (^in === 1'bx) begin
        out = 3'bxxx; // Fix: Propagate X if any input bit is X
    end else begin
        // Default output to zero for unspecified or invalid inputs
        out = 3'b000; 

        // Step 4: Combinational Logic for Encoding using conditional assignments
        case (in)
            8'b00000001: out = 3'b000; // in[0]
            8'b00000010: out = 3'b001; // in[1]
            8'b00000100: out = 3'b010; // in[2]
            8'b00001000: out = 3'b011; // in[3]
            8'b00010000: out = 3'b100; // in[4]
            8'b00100000: out = 3'b101; // in[5]
            8'b01000000: out = 3'b110; // in[6]
            8'b10000000: out = 3'b111; // in[7]
            default:     out = 3'b000; // Handle invalid cases - more than one bit is high or all bits are low
        endcase
    end

    // Step 5: Output Assignment
    // The assignment is done within the case statement and if-else block

    // Step 6: Handle Edge Cases
    // Edge cases and X propagation are handled in the if-else structure
end

endmodule