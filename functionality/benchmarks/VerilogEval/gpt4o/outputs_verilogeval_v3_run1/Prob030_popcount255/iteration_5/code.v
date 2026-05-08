module TopModule (
    input [254:0] in,  // 255-bit input
    output [7:0] out   // 8-bit output
);

    // Declare a wire to hold the total number of '1's
    wire [8:0] total_sum;

    // Initialize the total_sum to zero
    assign total_sum = 9'd0;

    // Step 1: Use a generate block to sum all bits in the input vector
    genvar i;
    generate
        for (i = 0; i < 255; i = i + 1) begin : count_bits
            // Accumulate the count of '1's
            assign total_sum = total_sum + in[i];
        end
    endgenerate

    // Step 2: Assign the final count to the output, ensuring it fits within 8 bits
    assign out = total_sum[7:0];

endmodule