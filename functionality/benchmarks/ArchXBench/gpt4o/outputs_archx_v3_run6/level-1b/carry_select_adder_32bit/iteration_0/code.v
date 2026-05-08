module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    // Internal signal declarations
    wire [3:0] sum0[7:0], sum1[7:0]; // Sums for each block with carry-in 0 and 1
    wire carry0[8:0], carry1[8:0];   // Carry-out for each block with carry-in 0 and 1
    wire selected_carry[8:0];        // Selected carry based on previous block's carry-out

    // Step 3: Initialize carry for the first block
    assign selected_carry[0] = cin;

    // Step 4: Loop through each 4-bit block
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : BLOCKS
            // Step 4b: Compute sum and carry for carry-in 0
            assign {carry0[i+1], sum0[i]} = A[i*4 +: 4] + B[i*4 +: 4] + 1'b0;

            // Step 4b: Compute sum and carry for carry-in 1
            assign {carry1[i+1], sum1[i]} = A[i*4 +: 4] + B[i*4 +: 4] + 1'b1;

            // Step 4c: Select the correct sum based on the actual carry-in
            assign sum[i*4 +: 4] = selected_carry[i] ? sum1[i] : sum0[i];

            // Step 4c: Select the correct carry-out based on the actual carry-in
            assign selected_carry[i+1] = selected_carry[i] ? carry1[i+1] : carry0[i+1];
        end
    endgenerate

    // Step 5: Assign the final carry-out
    assign cout = selected_carry[8];

endmodule