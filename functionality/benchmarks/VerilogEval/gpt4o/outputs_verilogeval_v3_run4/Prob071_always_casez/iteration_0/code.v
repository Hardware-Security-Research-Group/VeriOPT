module TopModule(
    input [7:0] in,  // Step 1: Declare the input port 'in' with 8 bits
    output reg [2:0] pos  // Step 1: Declare the output port 'pos' with 3 bits
);

    always @(*) begin
        // Step 2: Implement combinational logic for the priority encoding
        casez (in)
            // Step 3: Check each bit from least significant to most significant
            8'b00000001: pos = 3'd0;  // Least significant bit
            8'b0000001?: pos = 3'd1;
            8'b000001??: pos = 3'd2;
            8'b00001???: pos = 3'd3;
            8'b0001????: pos = 3'd4;
            8'b001?????: pos = 3'd5;
            8'b01??????: pos = 3'd6;
            8'b1???????: pos = 3'd7;
            default: pos = 3'd0; // Step 4: Assign pos to zero if no bits are high
        endcase
    end

endmodule