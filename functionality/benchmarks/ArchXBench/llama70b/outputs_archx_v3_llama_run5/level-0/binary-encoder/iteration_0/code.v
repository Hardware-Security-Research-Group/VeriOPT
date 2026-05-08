module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 1: Determine the output based on the input
// We will use a case statement to determine the output based on the input
// Since it's a one-hot input, we only need to check for the high bit
always @(*) begin
    // Step 2: Check for invalid inputs (more than one bit set or no bits set)
    if (~|in || |(in & (in - 1))) begin
        // Step 3: If the input is invalid, set the output to 0
        out = 3'b000;
    end else begin
        // Step 4: Determine the output based on the input
        case (1'b1) 
            in[0]: out = 3'b000;
            in[1]: out = 3'b001;
            in[2]: out = 3'b010;
            in[3]: out = 3'b011;
            in[4]: out = 3'b100;
            in[5]: out = 3'b101;
            in[6]: out = 3'b110;
            in[7]: out = 3'b111;
        endcase
    end
end

endmodule