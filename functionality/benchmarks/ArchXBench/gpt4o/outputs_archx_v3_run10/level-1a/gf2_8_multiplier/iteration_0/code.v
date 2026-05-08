module gf256_mult #(
    parameter MODE = "GENERIC"
) (
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] result
);

    // Internal variable for temporary result
    reg [15:0] temp_result;
    integer i;

    always @(*) begin
        // Step 2: Polynomial Multiplication over GF(2⁸)
        temp_result = 0;
        for (i = 0; i < 8; i = i + 1) begin
            // If the ith bit of b is set, XOR shifted a into temp_result
            if (b[i]) begin
                temp_result = temp_result ^ (a << i);
            end
        end

        // Step 3: Modulo Reduction by AES Polynomial (0x11B)
        for (i = 15; i >= 8; i = i - 1) begin
            // If the ith bit is set, perform reduction
            if (temp_result[i]) begin
                temp_result = temp_result ^ (8'h11B << (i - 8));
            end
        end

        // Step 5: Result Assignment
        result = temp_result[7:0];
    end

endmodule