module TopModule(
    input  [3:0] x,   // 4-bit input x
    input  [3:0] y,   // 4-bit input y
    output [4:0] sum  // 5-bit output sum, includes overflow
);

    // Internal wire to hold carry bits between full adders
    wire [4:0] carry;

    // Initialize the least significant carry bit to 0
    assign carry[0] = 0;

    // Full adder logic for each bit from 0 to 3
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : full_adder_loop
            // Step 3a: Calculate the sum bit for the current position
            assign sum[i] = x[i] ^ y[i] ^ carry[i];
            // Step 3b: Calculate the carry bit for the next position
            assign carry[i+1] = (x[i] & y[i]) | (x[i] & carry[i]) | (y[i] & carry[i]);
        end
    endgenerate

    // Step 4: Assign the overflow bit to the most significant bit of sum
    assign sum[4] = carry[4];

endmodule