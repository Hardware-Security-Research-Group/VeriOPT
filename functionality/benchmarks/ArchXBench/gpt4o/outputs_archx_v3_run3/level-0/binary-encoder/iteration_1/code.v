// Step 1: Module Declaration
module binary_encoder_8to3 (
    input  [7:0] in,       // One-hot 8-bit input
    output reg [2:0] out   // 3-bit binary output
);

// Step 5: Combinational Logic Implementation
always @(*) begin
    // Default assignment for invalid cases
    out = 3'b000; // Step 3: Handle Invalid Inputs - Default to 000
    
    // Fix for X-Propagation: Check for X states in the input
    if (^in === 1'bX) begin
        out = 3'bXXX; // Step 4: Propagation of X or Z
    end else begin
        // Step 2 & 5: Logic for One-Hot to Binary Conversion
        case (in)
            8'b00000001: out = 3'b000;
            8'b00000010: out = 3'b001;
            8'b00000100: out = 3'b010;
            8'b00001000: out = 3'b011;
            8'b00010000: out = 3'b100;
            8'b00100000: out = 3'b101;
            8'b01000000: out = 3'b110;
            8'b10000000: out = 3'b111;
            default: out = 3'b000; // Fix for Invalid Input Handling: Handle multiple active inputs
        endcase
    end
end

endmodule