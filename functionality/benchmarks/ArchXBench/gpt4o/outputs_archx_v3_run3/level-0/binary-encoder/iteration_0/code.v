// Step 1: Module Declaration
module binary_encoder_8to3 (
    input  [7:0] in,       // One-hot 8-bit input
    output reg [2:0] out   // 3-bit binary output
);

// Step 5: Combinational Logic Implementation
always @(*) begin
    // Default assignment for invalid cases
    out = 3'b000; // Step 3: Handle Invalid Inputs - Default to 000
    
    // Step 2 & 5: Logic for One-Hot to Binary Conversion
    case (1'b1)
        in[0]: out = 3'b000;
        in[1]: out = 3'b001;
        in[2]: out = 3'b010;
        in[3]: out = 3'b011;
        in[4]: out = 3'b100;
        in[5]: out = 3'b101;
        in[6]: out = 3'b110;
        in[7]: out = 3'b111;
        default: begin
            // Step 4: Propagation of X or Z
            if (^in === 1'bX || ^in === 1'bZ) begin
                out = 3'bXXX;
            end
        end
    endcase
end

endmodule