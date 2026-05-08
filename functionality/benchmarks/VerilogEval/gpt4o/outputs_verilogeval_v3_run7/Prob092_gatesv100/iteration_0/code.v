module TopModule (
    input [99:0] in,           // 100-bit input vector
    output reg [99:0] out_both, // 100-bit output vector for "both" logic
    output reg [99:0] out_any,  // 100-bit output vector for "any" logic
    output reg [99:0] out_different // 100-bit output vector for "different" logic
);

    // Step 3: Implement Logic for `out_both`
    // Iterate over the indices from 0 to 98
    integer i;
    always @(*) begin
        for (i = 0; i < 99; i = i + 1) begin
            out_both[i] = in[i] & in[i+1]; // Check if both in[i] and in[i+1] are 1
        end
        out_both[99] = 0; // Set out_both[99] to 0
    end

    // Step 4: Implement Logic for `out_any`
    // Iterate over the indices from 1 to 99
    always @(*) begin
        for (i = 1; i < 100; i = i + 1) begin
            out_any[i] = in[i] | in[i-1]; // Check if either in[i] or in[i-1] is 1
        end
        out_any[0] = 0; // Set out_any[0] to 0
    end

    // Step 5: Implement Logic for `out_different`
    // Iterate over the indices from 0 to 99
    always @(*) begin
        for (i = 0; i < 99; i = i + 1) begin
            out_different[i] = in[i] ^ in[i+1]; // Check if in[i] is different from in[i+1]
        end
        out_different[99] = in[99] ^ in[0]; // Handle wrap-around condition
    end

endmodule