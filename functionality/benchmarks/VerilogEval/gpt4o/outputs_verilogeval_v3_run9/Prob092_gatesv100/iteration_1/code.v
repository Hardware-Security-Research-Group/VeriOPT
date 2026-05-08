module TopModule(
    input [99:0] in,
    output [99:0] out_both,
    output [99:0] out_any,
    output [99:0] out_different
);

    // Step 3: Logic for `out_both`
    // Iterate through bits 99 to 1
    genvar i;
    generate
        for (i = 99; i > 0; i = i - 1) begin : gen_out_both
            assign out_both[i-1] = in[i] & in[i-1];
        end
    endgenerate
    // Set `out_both[99]` to 0
    assign out_both[99] = 0;

    // Step 4: Logic for `out_any`
    // Fix: Ensure each bit of `out_any` has a single driver
    generate
        for (i = 1; i < 100; i = i + 1) begin : gen_out_any
            assign out_any[i] = in[i] | in[i-1];
        end
    endgenerate
    // Set `out_any[0]` to 0
    assign out_any[0] = 0;

    // Step 5: Logic for `out_different`
    // Iterate through bits 0 to 98
    generate
        for (i = 0; i < 99; i = i + 1) begin : gen_out_different
            assign out_different[i] = in[i] ^ in[i+1];
        end
    endgenerate
    // Handle wrap-around condition for `out_different[99]`
    assign out_different[99] = in[99] ^ in[0];

endmodule