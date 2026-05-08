module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

// Step 1: Module Declaration
// The module is declared above with input 'in[7:0]' and output 'out[2:0]'.

// Step 2: Combinational Logic for Encoding
always @(*) begin
    // Default output is 3'b000
    out = 3'b000;

    // Step 3: Handle Invalid Inputs
    // Check if exactly one bit is set using the one-hot encoding assumption
    case (in)
        8'b00000001: out = 3'b000;  // Input 0
        8'b00000010: out = 3'b001;  // Input 1
        8'b00000100: out = 3'b010;  // Input 2
        8'b00001000: out = 3'b011;  // Input 3
        8'b00010000: out = 3'b100;  // Input 4
        8'b00100000: out = 3'b101;  // Input 5
        8'b01000000: out = 3'b110;  // Input 6
        8'b10000000: out = 3'b111;  // Input 7
        default: out = 3'b000;      // Invalid input (no or multiple bits set)
    endcase

    // Propagate X or Z on any input to output
    if (^in === 1'bX) begin
        out = 3'bxxx;
    end
end

endmodule