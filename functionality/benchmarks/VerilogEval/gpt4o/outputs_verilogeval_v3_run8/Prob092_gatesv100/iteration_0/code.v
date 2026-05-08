module TopModule(
    input [99:0] in,
    output [99:0] out_both,
    output [99:0] out_any,
    output [99:0] out_different
);

    // Step 2: Implement `out_both` Calculation
    // Iterate over the bits of `in` from 0 to 98
    genvar i;
    generate
        for (i = 0; i < 99; i = i + 1) begin : gen_out_both
            // Assign `out_both[i]` to be the logical AND of `in[i]` and `in[i+1]`
            assign out_both[i] = in[i] & in[i+1];
        end
    endgenerate
    // Set `out_both[99]` to 0 since `in[99]` has no neighbor to the left
    assign out_both[99] = 1'b0;

    // Step 3: Implement `out_any` Calculation
    // Iterate over the bits of `in` from 1 to 99
    generate
        for (i = 1; i < 100; i = i + 1) begin : gen_out_any
            // Assign `out_any[i]` to be the logical OR of `in[i]` and `in[i-1]`
            assign out_any[i] = in[i] | in[i-1];
        end
    endgenerate
    // Set `out_any[0]` to 0 since `in[0]` has no neighbor to the right
    assign out_any[0] = 1'b0;

    // Step 4: Implement `out_different` Calculation
    // Iterate over the bits of `in` from 0 to 98
    generate
        for (i = 0; i < 99; i = i + 1) begin : gen_out_different
            // Assign `out_different[i]` to be the result of the logical XOR of `in[i]` and `in[i+1]`
            assign out_different[i] = in[i] ^ in[i+1];
        end
    endgenerate
    // Assign `out_different[99]` to be the result of the logical XOR of `in[99]` and `in[0]` to account for the wrapping around behavior
    assign out_different[99] = in[99] ^ in[0];

endmodule