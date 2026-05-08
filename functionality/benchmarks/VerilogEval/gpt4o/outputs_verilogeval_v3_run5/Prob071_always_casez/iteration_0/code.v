module TopModule (
    input [7:0] in,   // Step 1: Declare the 8-bit input
    output reg [2:0] pos  // Step 1: Declare the 3-bit output for position
);

    // Step 2: Begin combinational logic for priority encoding
    always @(*) begin
        // Step 3: Check each bit of 'in' starting from LSB to MSB
        // and assign the position to 'pos' as soon as a high bit is found
        if (in[0] == 1'b1) begin
            pos = 3'd0;
        end else if (in[1] == 1'b1) begin
            pos = 3'd1;
        end else if (in[2] == 1'b1) begin
            pos = 3'd2;
        end else if (in[3] == 1'b1) begin
            pos = 3'd3;
        end else if (in[4] == 1'b1) begin
            pos = 3'd4;
        end else if (in[5] == 1'b1) begin
            pos = 3'd5;
        end else if (in[6] == 1'b1) begin
            pos = 3'd6;
        end else if (in[7] == 1'b1) begin
            pos = 3'd7;
        end else begin
            // Step 4: Handle the case where no bits are high
            pos = 3'd0; // Default to zero if no high bits are found
        end
    end

endmodule