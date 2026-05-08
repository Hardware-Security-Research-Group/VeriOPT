module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

// Step 2: One-hot Input Verification
// Check if the input has exactly one bit set or contains any unknown 'x' or 'z' state
wire invalid_input = (in !== 8'b1) && (in !== 8'b10) && (in !== 8'b100) && 
                     (in !== 8'b1000) && (in !== 8'b10000) && (in !== 8'b100000) && 
                     (in !== 8'b1000000) && (in !== 8'b10000000);

always @(*) begin
    // Step 3: Mapping One-hot Inputs to Binary Outputs
    if (invalid_input) begin
        // Step 4: Handle Invalid Inputs
        // Drive output to 0 if input is not one-hot or contains unknown states
        out = 3'b0;
    end else begin
        // Map valid one-hot input to corresponding binary index
        case (in)
            8'b00000001: out = 3'b000;
            8'b00000010: out = 3'b001;
            8'b00000100: out = 3'b010;
            8'b00001000: out = 3'b011;
            8'b00010000: out = 3'b100;
            8'b00100000: out = 3'b101;
            8'b01000000: out = 3'b110;
            8'b10000000: out = 3'b111;
            default: out = 3'b000; // For any other case, set output to 0
        endcase
    end
end

endmodule