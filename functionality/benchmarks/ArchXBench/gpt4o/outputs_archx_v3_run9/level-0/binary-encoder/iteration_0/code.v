module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

    // Step 3: Implement combinational logic for encoding
    always @* begin
        // Step 3: Initialize the output to zero by default
        out = 3'b000;

        // Step 4: Propagate X/Z states if present in the input
        if (^in === 1'bx) begin
            out = 3'bxxx; // Propagate unknowns
        end else begin
            // Step 3: One-hot encoding to binary conversion
            case (in)
                8'b0000_0001: out = 3'b000; // Input index 0
                8'b0000_0010: out = 3'b001; // Input index 1
                8'b0000_0100: out = 3'b010; // Input index 2
                8'b0000_1000: out = 3'b011; // Input index 3
                8'b0001_0000: out = 3'b100; // Input index 4
                8'b0010_0000: out = 3'b101; // Input index 5
                8'b0100_0000: out = 3'b110; // Input index 6
                8'b1000_0000: out = 3'b111; // Input index 7
                default:      out = 3'b000; // No or multiple bits set
            endcase
        end
    end
endmodule