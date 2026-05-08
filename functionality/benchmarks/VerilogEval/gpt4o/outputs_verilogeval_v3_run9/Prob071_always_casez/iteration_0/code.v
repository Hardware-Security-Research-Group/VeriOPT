module TopModule (
    input [7:0] in,    // Step 2: Define input port 'in' as an 8-bit vector
    output reg [2:0] pos // Step 2: Define output port 'pos' as a 3-bit vector
);

    // Step 5: Implement the logic in a combinational block
    always @(*) begin
        // Step 3: Implement the Priority Encoding Logic
        // Check each bit from least significant to most significant
        if (in[0]) begin
            pos = 3'd0; // LSB is '1', position is 0
        end else if (in[1]) begin
            pos = 3'd1; // Second bit is '1', position is 1
        end else if (in[2]) begin
            pos = 3'd2; // Third bit is '1', position is 2
        end else if (in[3]) begin
            pos = 3'd3; // Fourth bit is '1', position is 3
        end else if (in[4]) begin
            pos = 3'd4; // Fifth bit is '1', position is 4
        end else if (in[5]) begin
            pos = 3'd5; // Sixth bit is '1', position is 5
        end else if (in[6]) begin
            pos = 3'd6; // Seventh bit is '1', position is 6
        end else if (in[7]) begin
            pos = 3'd7; // MSB is '1', position is 7
        end else begin
            pos = 3'd0; // Step 4: Handle edge case when all bits are '0'
        end
    end

endmodule