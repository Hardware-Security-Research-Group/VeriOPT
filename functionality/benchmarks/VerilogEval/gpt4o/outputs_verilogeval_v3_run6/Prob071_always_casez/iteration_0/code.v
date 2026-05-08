module TopModule (
    input [7:0] in,     // 8-bit input vector
    output reg [2:0] pos // 3-bit output representing position of first high bit
);

    // Step 2: Priority Encoder Logic
    // Implementing the combinational logic to determine the position of the first high bit
    always @(*) begin
        // Step 3: Zero Input Handling
        // Default assignment to handle the case where no bits are high
        pos = 3'b000;
        
        // Check each bit starting from LSB to MSB
        if (in[0]) begin
            pos = 3'b000; // If in[0] is high, position is 0
        end else if (in[1]) begin
            pos = 3'b001; // If in[1] is high, position is 1
        end else if (in[2]) begin
            pos = 3'b010; // If in[2] is high, position is 2
        end else if (in[3]) begin
            pos = 3'b011; // If in[3] is high, position is 3
        end else if (in[4]) begin
            pos = 3'b100; // If in[4] is high, position is 4
        end else if (in[5]) begin
            pos = 3'b101; // If in[5] is high, position is 5
        end else if (in[6]) begin
            pos = 3'b110; // If in[6] is high, position is 6
        end else if (in[7]) begin
            pos = 3'b111; // If in[7] is high, position is 7
        end
        // If no bits are high, pos remains 3'b000 due to the default assignment
    end

endmodule