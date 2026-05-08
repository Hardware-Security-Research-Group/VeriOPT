module TopModule (
    input [254:0] in,  // 255-bit input
    output [7:0] out   // 8-bit output
);

    // Step 2 & 3: Declare intermediate variables with sufficient width (9 bits) to prevent overflow
    wire [8:0] partial_sum1, partial_sum2, partial_sum3, partial_sum4;
    wire [8:0] partial_sum5, partial_sum6;
    wire [8:0] total_sum;

    // Step 3: Implement bit counting logic using hierarchical reduction
    // Sum the bits in groups of 32 and ensure no overflow by using 9-bit wires

    // Fix: Add leading zeros to ensure partial sums don't overflow
    assign partial_sum1 = {1'b0, in[31:0]}   + {1'b0, in[63:32]};
    assign partial_sum2 = {1'b0, in[95:64]}  + {1'b0, in[127:96]};
    assign partial_sum3 = {1'b0, in[159:128]} + {1'b0, in[191:160]};
    assign partial_sum4 = {1'b0, in[223:192]} + {1'b0, in[254:224]};

    // Combine partial sums to get a total
    assign partial_sum5 = partial_sum1 + partial_sum2;
    assign partial_sum6 = partial_sum3 + partial_sum4;

    // Combine the last set of partial sums
    assign total_sum = partial_sum5 + partial_sum6;

    // Step 4: Assign the final count to the output
    // Fix: Ensure the final sum is reduced to 8 bits
    assign out = total_sum[7:0];

endmodule