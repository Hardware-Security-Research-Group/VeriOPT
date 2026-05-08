module TopModule (
    input [99:0] in,
    output [99:0] out_both,
    output [99:0] out_any,
    output [99:0] out_different
);

    // Step 1: Declare the Module
    // Module name: TopModule
    // Input: 100-bit vector 'in'
    // Outputs: 100-bit vectors 'out_both', 'out_any', 'out_different'

    // Step 2: Implement 'out_both' Logic
    // Iterate from 98 to 0: Check if both in[i] and in[i+1] are 1
    // out_both[99] is set to 0 due to no left neighbor
    genvar i;
    generate
        for (i = 0; i < 99; i = i + 1) begin : out_both_logic
            assign out_both[i] = in[i] & in[i+1];
        end
    endgenerate
    assign out_both[99] = 1'b0;

    // Step 3: Implement 'out_any' Logic
    // Iterate from 1 to 99: Check if either in[i] or in[i-1] is 1
    // out_any[0] is set to 0 due to no right neighbor
    generate
        for (i = 1; i < 100; i = i + 1) begin : out_any_logic
            assign out_any[i] = in[i] | in[i-1];
        end
    endgenerate
    assign out_any[0] = 1'b0;

    // Step 4: Implement 'out_different' Logic
    // Iterate from 0 to 99: Check if in[i] is different from left neighbor
    // Wrap around: in[99] compares with in[0]
    generate
        for (i = 0; i < 99; i = i + 1) begin : out_different_logic
            assign out_different[i] = in[i] ^ in[i+1];
        end
    endgenerate
    assign out_different[99] = in[99] ^ in[0];

    // Step 5: Combine Logic in Assign Blocks
    // The logic is implemented using combinational assign statements
    // to ensure proper functionality without a clock signal

endmodule