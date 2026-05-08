module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out // Fix 1: Changed output type to reg
);

// Step 1: Determine the output based on the input
// We will use a case statement to determine the output based on the input
// Since it's a one-hot input, we only need to check for the high bit
always @(*) begin
    // Step 2: Check for invalid inputs (more than one bit set or no bits set)
    if (~|in) begin // input vector has no bits set
        // Step 3: If the input vector has no bits set, set the output to 0
        out = 3'b000; // Fix 2: Set output to 0 for invalid input
    end else if (|in & (in - 1)) begin // more than one bit set
        // Step 4: If more than one bit is set, set the output to 0
        out = 3'b000; // Fix 3: Set output to 0 for multiple bits set
    end else begin
        // Step 5: Determine the output based on the input
        // Iterate over the input bits and find the first high bit
        for (int i = 0; i < 8; i++) begin
            if (in[i] == 1'b1) begin
                // Step 6: Set the output based on the index of the high bit
                case (i)
                    0: out = 3'b000;
                    1: out = 3'b001;
                    2: out = 3'b010;
                    3: out = 3'b011;
                    4: out = 3'b100;
                    5: out = 3'b101;
                    6: out = 3'b110;
                    7: out = 3'b111;
                endcase
            end else if (in[i] == 1'bx || in[i] == 1'bz) begin
                // Step 7: If any input bit is X or Z, propagate it to the output
                // Fix 4: Set output to X for X or Z input
                out = 3'bx;
            end
        end
    end
end

endmodule