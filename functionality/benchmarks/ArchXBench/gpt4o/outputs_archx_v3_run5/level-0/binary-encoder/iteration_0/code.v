module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

// Implementation Step 1: Module Declaration
// The module is declared with input and output ports

// Implementation Step 2: Input and Output Definition
// Define an 8-bit input vector 'in' and a 3-bit output vector 'out'

// Implementation Step 3: Logic Implementation
always @* begin
    case (in)
        8'b00000001: out = 3'b000; // Input bit 0 is high
        8'b00000010: out = 3'b001; // Input bit 1 is high
        8'b00000100: out = 3'b010; // Input bit 2 is high
        8'b00001000: out = 3'b011; // Input bit 3 is high
        8'b00010000: out = 3'b100; // Input bit 4 is high
        8'b00100000: out = 3'b101; // Input bit 5 is high
        8'b01000000: out = 3'b110; // Input bit 6 is high
        8'b10000000: out = 3'b111; // Input bit 7 is high

        // Implementation Step 4: Error Handling
        // If no bits or more than one bit is set, output should be 0
        // This is the default case
        default: out = 3'b000;
    endcase
end

// Implementation Step 5: Combinational Logic Constraints
// Ensure the logic is purely combinational; no sequential elements are used

endmodule