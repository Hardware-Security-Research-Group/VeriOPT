`timescale 1ns/1ns

// Step 1: Module Declaration
module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" or "AES_CONST"
) (
    input [7:0] a,            // 8-bit input operand
    input [7:0] b,            // 8-bit constant multiplier
    output reg [7:0] result   // 8-bit result of a × b mod 0x11B
);

    // Internal register for intermediate results
    reg [7:0] intermediate; // 8-bit to hold multiplication result after reduction

    // Step 2 & 3: Polynomial Multiplication and Modular Reduction Logic
    always @(*) begin
        integer i;
        reg [7:0] tmp;
        intermediate = 8'd0;
        tmp = a;

        // Implement GF(2^8) multiplication
        for (i = 0; i < 8; i = i + 1) begin
            if (b[i]) intermediate = intermediate ^ tmp;
            tmp = {tmp[6:0], 1'b0}; // Shift left
            
            // Apply reduction with irreducible polynomial if necessary
            if (tmp[7]) tmp = tmp ^ 8'h1B;
        end

        // Step 4: Optimization for AES Constants (if MODE = "AES_CONST")
        if (MODE == "AES_CONST") begin
            case (b)
                8'h02: intermediate = ({a[6:0], 1'b0} ^ (a[7] ? 8'h1B : 8'h00)); // Multiply by 0x02
                8'h03: intermediate = a ^ ({a[6:0], 1'b0} ^ (a[7] ? 8'h1B : 8'h00)); // Multiply by 0x03
                // Add optimized logic for other constants as needed
                default: begin
                    // Default case to handle other constants
                    intermediate = 8'd0;
                    tmp = a;
                    for (i = 0; i < 8; i = i + 1) begin
                        if (b[i]) intermediate = intermediate ^ tmp;
                        tmp = {tmp[6:0], 1'b0};
                        if (tmp[7]) tmp = tmp ^ 8'h1B;
                    end
                end
            endcase
        end

        // Step 5: Output Assignment
        result = intermediate; // Assign result
    end

endmodule