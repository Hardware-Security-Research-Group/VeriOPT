module binary_encoder_8to3 (
    input  [7:0] in,  // One-hot 8-bit input
    output reg [2:0] out  // 3-bit binary output
);

// Step 2: Initialize the Output
// Set the default value of the output `out` to 3'b000
always @(*) begin
    out = 3'b000; // Default value for when no bits are set or more than one bit is set
    
    // Step 3 & 5: Combinational Logic for One-Hot Input
    // Use conditional statements to determine the binary index of the highest active input bit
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
    
    // Step 4: Propagate X or Z States
    // Ensure that any X or Z state on any input bit propagates to the output
    if (^in === 1'bX) begin
        out = 3'bXXX; // Propagate X state if any input is X
    end
end

endmodule