module gf256_mult #(
    parameter MODE = "GENERIC"
) (
    input [7:0] a,             // Operand A
    input [7:0] b,             // Operand B
    output reg [7:0] result    // Result of a × b mod 0x11B in GF(2⁸)
);

    // Intermediate wires and registers
    reg [15:0] p; // Product before reduction
    reg [7:0] temp;

    // Step 2: Handle the Multiplication
    always @* begin
        // Initialize product
        p = 0;

        // Fix: Ensure zero handling
        if (a == 0 || b == 0) begin
            result = 0; // If either operand is zero, result is zero
        end else begin
            if (MODE == "GENERIC") begin
                // Perform polynomial multiplication
                integer i;
                reg [15:0] tmp;
                tmp = a;
                p = 16'd0;
                for (i = 0; i < 8; i = i + 1) begin
                    if (b[i])
                        p = p ^ (tmp << i); // XOR shifted tmp if b's bit is set
                    if (tmp[7]) // Check if the leading bit is 1 for reduction
                        tmp = (tmp << 1) ^ 8'h1B; // Reduce using AES polynomial
                    else
                        tmp = tmp << 1;
                end
            end else begin
                // Optimized multiplication for AES constants
                case (b)
                    8'h01: p = a; // Fix: Implement multiplication by 1
                    8'h02: p = (a << 1) ^ ((a[7]) ? 8'h1B : 8'h00);
                    8'h03: p = (a << 1) ^ ((a[7]) ? 8'h1B : 8'h00) ^ a;
                    8'h09: p = (a << 3) ^ a ^ ((a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00));
                    8'h0B: p = (a << 3) ^ (a << 1) ^ a ^ ((a[7] ? 8'h1B : 8'h00) ^ (a[5] ? 8'h1B : 8'h00));
                    8'h0D: p = (a << 3) ^ (a << 2) ^ a ^ ((a[7] ? 8'h1B : 8'h00) ^ (a[4] ? 8'h1B : 8'h00));
                    8'h0E: p = (a << 3) ^ (a << 2) ^ (a << 1) ^ ((a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00) ^ (a[5] ? 8'h1B : 8'h00));
                    default: p = 0;
                endcase
            end

            // Step 3: Reduction by AES Irreducible Polynomial
            // Reduction logic to compute result = p mod 0x11B
            temp = p[7:0];
            if (p[15:8] != 0) begin
                // Check for higher degree terms and reduce
                temp = temp ^ (p[15] ? 8'h1B : 0) ^ (p[14] ? (8'h1B << 1) : 0)
                       ^ (p[13] ? (8'h1B << 2) : 0) ^ (p[12] ? (8'h1B << 3) : 0)
                       ^ (p[11] ? (8'h1B << 4) : 0);
            end

            // Step 4: Assign the final result
            result = temp; // Assign reduced value
        end
    end
endmodule