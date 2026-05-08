// Step 1: Define the 16-bit Carry-Lookahead Adder (CLA) block
module adder_16bit (
    input [15:0] A,
    input [15:0] B,
    input C_in, // Carry-in port
    output [15:0] S,
    output C_out
);

    // Implementation step: Generate G and P signals
    wire [15:0] G;
    wire [15:0] P;
    wire [15:0] C_int;

    // Step 3: Implement the 16-bit CLA block equations
    // Generate G and P signals
    for (genvar i = 0; i < 16; i++) begin
        // Step 3: Implement the 16-bit CLA block equations
        assign G[i] = A[i] & B[i];
        assign P[i] = A[i] ^ B[i];
    end

    // Implementation step: Generate C signal
    assign C_int[0] = G[0] | C_in;
    for (genvar i = 1; i < 16; i++) begin
        // Step 3: Implement the 16-bit CLA block equations
        assign C_int[i] = G[i] | (P[i-1] & C_int[i-1]);
    end
    assign C_out = C_int[15];

    // Implementation step: Generate S signal
    for (genvar i = 0; i < 16; i++) begin
        // Step 3: Implement the 16-bit CLA block equations
        assign S[i] = P[i] ^ C_int[i];
    end

endmodule

// Step 2: Define the top-level 32-bit adder module
module adder_32bit (
    input [31:0] A, // Modified to match the testbench
    input [31:0] B, // Modified to match the testbench
    output [31:0] S, // Modified to match the testbench
    output C32
);

    // Implementation step: Split inputs into lower and upper 16 bits
    // Fix: Modified the bit range to match the 32-bit input
    wire [15:0] A_lo;
    wire [15:0] B_lo;
    wire [15:0] A_hi;
    wire [15:0] B_hi;

    // Fix: Modified the bit range to match the 32-bit input
    assign A_lo = A[15:0];
    assign B_lo = B[15:0];
    assign A_hi = A[31:16];
    assign B_hi = B[31:16];

    // Instantiate 16-bit CLA blocks
    wire [15:0] S_lo;
    wire [15:0] S_hi;
    wire C_lo;
    wire C_hi;

    // Implementation step: Instantiate 16-bit CLA blocks
    // Use the carry-out signal from the lower 16-bit CLA block as the carry-in signal for the upper 16-bit CLA block
    adder_16bit uut_lo (
        .A(A_lo),
        .B(B_lo),
        .C_in(1'b0), // No carry-in for the lower 16-bit CLA block
        .S(S_lo),
        .C_out(C_lo)
    );

    adder_16bit uut_hi (
        .A(A_hi),
        .B(B_hi),
        .C_in(C_lo), // Use the carry-out signal from the lower 16-bit CLA block as the carry-in signal for the upper 16-bit CLA block
        .S(S_hi),
        .C_out(C_hi)
    );

    // Implementation step: Generate sum output
    // Fix: Modified the bit range to match the 32-bit output
    assign S[15:0] = S_lo;
    assign S[31:16] = S_hi;

    // Implementation step: Generate carry-out output
    assign C32 = C_hi;

endmodule