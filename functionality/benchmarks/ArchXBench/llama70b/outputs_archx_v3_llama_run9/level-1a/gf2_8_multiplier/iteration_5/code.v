// Define the Galois Field GF(2^8) and the Irreducible Polynomial
module gf256_mult #(
    parameter MODE = "GENERIC"
) (
    input clk,
    input [7:0] a,
    input [7:0] b,
    output wire [7:0] result
);

reg [7:0] temp_result;

// Modular polynomial multiplication using bitwise operations
function [7:0] mod_poly_mult;
    input [7:0] a, b;
    reg [7:0] result;
    integer i;
    begin
        result = 8'd0;
        for (i = 0; i < 8; i = i + 1) begin
            if (b[i]) begin
                // Perform the multiplication using bitwise operations
                result = result ^ (a << i);
            end
        end
        mod_poly_mult = result;
    end
endfunction

// Reduction modulo the irreducible polynomial using a complex algorithm
function [7:0] reduce_mod;
    input [7:0] a;
    reg [7:0] result;
    begin
        result = a;
        while (result[7] == 1'b1) begin
            // Perform the reduction using a complex algorithm
            result = result ^ (8'h11b); // Fix: Use the correct irreducible polynomial
        end
        reduce_mod = result;
    end
endfunction

// AES constant multiplication mode using a complex algorithm
function [7:0] aes_const_mult;
    input [7:0] a, b;
    reg [7:0] result;
    begin
        case (b)
            8'h01: result = a;
            8'h02: result = reduce_mod(mod_poly_mult(a, 8'h02));
            8'h03: result = reduce_mod(mod_poly_mult(a, 8'h03));
            8'h09: result = reduce_mod(mod_poly_mult(a, 8'h09));
            8'h0b: result = reduce_mod(mod_poly_mult(a, 8'h0b));
            8'h0d: result = reduce_mod(mod_poly_mult(a, 8'h0d));
            8'h0e: result = reduce_mod(mod_poly_mult(a, 8'h0e));
            default: begin
                // Handle the case where the input is not a valid constant
                result = 8'd0;
            end
        endcase
        aes_const_mult = result;
    end
endfunction

// Add handling for zero inputs
always @(posedge clk) begin
    if (a == 8'd0 || b == 8'd0) begin
        // Handle the case where the input is zero
        temp_result = 8'd0;
    end else if (MODE == "AES_CONST") begin
        // Perform the AES constant multiplication mode
        temp_result = aes_const_mult(a, b);
    end else begin
        // Perform the modular polynomial multiplication and reduction
        temp_result = reduce_mod(mod_poly_mult(a, b));
    end
end

assign result = temp_result;

endmodule