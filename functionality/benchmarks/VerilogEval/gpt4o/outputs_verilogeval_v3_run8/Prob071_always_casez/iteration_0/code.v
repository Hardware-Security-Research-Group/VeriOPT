module TopModule (
    input [7:0] in,     // 8-bit input vector
    output reg [2:0] pos // 3-bit output indicating the position of the first high bit
);

// Step 2: Initialize the output to zero.
initial begin
    pos = 3'd0;
end

// Step 3: Priority encoding logic
always @(*) begin
    casez(in)
        8'b00000001: pos = 3'd0; // LSB is high
        8'b0000001?: pos = 3'd1; // Second LSB is high
        8'b000001??: pos = 3'd2; // Third LSB is high
        8'b00001???: pos = 3'd3; // Fourth LSB is high
        8'b0001????: pos = 3'd4; // Fifth LSB is high
        8'b001?????: pos = 3'd5; // Sixth LSB is high
        8'b01??????: pos = 3'd6; // Seventh LSB is high
        8'b1???????: pos = 3'd7; // MSB is high
        default: pos = 3'd0;     // No bits are high
    endcase
end

endmodule