module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

// Determine the output based on the input
// We will use a case statement to determine the output based on the input
// Since it's a one-hot input, we only need to check for the high bit
always @(*) begin
    // Check for invalid inputs (more than one bit set or no bits set)
    if (~|in) begin // input vector has no bits set
        // If the input vector has no bits set, set the output to 0
        out = 3'b000; // Fix 1: Set output to 0 for no bits set
    end else if (|in & (in - 1)) begin // more than one bit set
        // If more than one bit is set, set the output to 0
        out = 3'b000; // Fix 2: Set output to 0 for more than one bit set
    end else begin
        // Determine the output based on the input
        // Iterate over the input bits and find the first high bit
        for (int i = 0; i < 8; i++) begin
            if (in[i] == 1'b1) begin
                // Set the output based on the index of the high bit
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
                // Fix 3: Break the loop once we find the first high bit
                break;
            end else if (in[i] == 1'bx || in[i] == 1'bz) begin
                // If any input bit is X or Z, propagate it to the output
                out = 3'bx; // Fix 4: Propagate X or Z to output
                // Fix 5: Break the loop once we find the first X or Z bit
                break;
            end
        end
    end
end

endmodule