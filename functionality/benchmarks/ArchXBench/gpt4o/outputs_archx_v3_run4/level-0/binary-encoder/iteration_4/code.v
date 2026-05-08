module binary_encoder_8to3 (
    input  [7:0] in,  // One-hot 8-bit input
    output reg [2:0] out  // 3-bit binary output
);

// Fix: Declare integer variables outside the always block
integer i;
integer count;

always @(*) begin
    // Initialize the output to 0
    out = 3'b000;

    // Fix: Properly initialize the count variable at the start of the always block
    count = 0;
    
    // Count the number of active bits in the input
    for (i = 0; i < 8; i = i + 1) begin
        if (in[i] === 1'b1) begin
            count = count + 1;
        end
    end
    
    // Check if only one bit is set
    if (count == 1) begin
        // Determine which bit is set and assign the corresponding output
        if (in[7]) begin
            out = 3'b111; // If in[7] is high
        end else if (in[6]) begin
            out = 3'b110; // If in[6] is high
        end else if (in[5]) begin
            out = 3'b101; // If in[5] is high
        end else if (in[4]) begin
            out = 3'b100; // If in[4] is high
        end else if (in[3]) begin
            out = 3'b011; // If in[3] is high
        end else if (in[2]) begin
            out = 3'b010; // If in[2] is high
        end else if (in[1]) begin
            out = 3'b001; // If in[1] is high
        end else if (in[0]) begin
            out = 3'b000; // If in[0] is high
        end
    end else begin
        // Ensure out remains 3'b000 if count is not 1
        out = 3'b000;
    end
    
    // Propagate X or Z States
    // Ensure that any X or Z state on any input bit propagates to the output
    if (^in === 1'bX) begin
        out = 3'bXXX; // Propagate X state if any input is X
    end
end

endmodule