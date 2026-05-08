module TopModule(
    input [3:0] in,  // 4-bit input vector
    output reg [1:0] pos  // 2-bit output vector
);

integer i;

// Fix: Initialize pos to 0 to avoid undefined values
always @(*) begin
    pos = 2'b00;  // Initialize pos to 0
    // Fix: Use a loop to iterate through the input bits from most significant to least significant
    for (i = 3; i >= 0; i--) begin
        // Fix: Assign pos to the index of the first set bit
        if (in[i]) begin
            // Fix: Convert the index to a 2-bit value
            case (i)
                3: pos = 2'b11;  // Most significant bit
                2: pos = 2'b10;
                1: pos = 2'b01;
                0: pos = 2'b00;  // Least significant bit
            endcase
            break;
        end
    end
end

endmodule