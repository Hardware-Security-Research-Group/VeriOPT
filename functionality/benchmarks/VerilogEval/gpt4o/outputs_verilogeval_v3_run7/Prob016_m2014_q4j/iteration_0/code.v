module TopModule (
    input [3:0] x,   // 4-bit input x
    input [3:0] y,   // 4-bit input y
    output [4:0] sum // 5-bit output sum including overflow bit
);

    // Step 3: Declare internal wires for carry
    wire [4:0] carry;

    // Step 3: Initialize the first carry to 0
    assign carry[0] = 1'b0;

    // Step 2 and Step 4: Full Adder Logic for each bit
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin: full_adder
            // Substep 2a: Calculate sum for each bit
            assign sum[i] = x[i] ^ y[i] ^ carry[i];

            // Substep 2b: Calculate carry for each bit
            assign carry[i+1] = (x[i] & y[i]) | (x[i] & carry[i]) | (y[i] & carry[i]);
        end
    endgenerate

    // Step 5: Assign the overflow bit
    assign sum[4] = carry[4];

endmodule