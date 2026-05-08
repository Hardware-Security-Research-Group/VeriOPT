module TopModule(
    input  [99:0] in,
    output [99:0] out_both,
    output [99:0] out_any,
    output [99:0] out_different
);

    // Step 2: out_both Logic
    // Loop through bits 98 down to 0, set out_both[i] to 1 if both in[i] and in[i+1] are 1
    genvar i;
    generate
        for (i = 0; i < 99; i = i + 1) begin : both_logic
            assign out_both[i] = in[i] & in[i+1];
        end
    endgenerate
    // Set out_both[99] to 0 since it has no neighbor to the left
    assign out_both[99] = 0;

    // Step 3: out_any Logic
    // Loop through bits 1 to 99, set out_any[i] to 1 if either in[i] or in[i-1] is 1
    generate
        for (i = 1; i < 100; i = i + 1) begin : any_logic
            assign out_any[i] = in[i] | in[i-1];
        end
    endgenerate
    // Set out_any[0] to 0 since it has no neighbor to the right
    assign out_any[0] = 0;

    // Step 4: out_different Logic
    // Loop through bits 99 down to 0, set out_different[i] to 1 if in[i] is different from in[(i+1)%100]
    generate
        for (i = 0; i < 99; i = i + 1) begin : different_logic
            assign out_different[i] = in[i] ^ in[i+1];
        end
    endgenerate
    // Special case for wrapping around: compare in[99] with in[0]
    assign out_different[99] = in[99] ^ in[0];

endmodule