module TopModule (
    input [2:0] a,       // 3-bit input
    output reg [15:0] q  // 16-bit output
);

// Step 2: Combinational logic using case statement
// Implementing the logic to map input 'a' to output 'q' based on the given waveform table
always @(*) begin
    case (a)
        3'b000: q = 16'h1232;  // Mapping for a = 0
        3'b001: q = 16'haee0;  // Mapping for a = 1
        3'b010: q = 16'h27d4;  // Mapping for a = 2
        3'b011: q = 16'h5a0e;  // Mapping for a = 3
        3'b100: q = 16'h2066;  // Mapping for a = 4
        3'b101: q = 16'h64ce;  // Mapping for a = 5
        3'b110: q = 16'hc526;  // Mapping for a = 6
        3'b111: q = 16'h2f19;  // Mapping for a = 7
        default: q = 16'h0000; // Default case to handle unexpected values of 'a'
    endcase
end

endmodule