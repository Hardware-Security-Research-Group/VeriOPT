module TopModule (
    input [99:0] in,
    output reg [99:0] out_both,
    output reg [99:0] out_any,
    output reg [99:0] out_different
);

    integer i;

    // Step 2: Initialize Output Vectors
    initial begin
        out_both[99] = 0; // No left neighbor for in[99]
        out_any[0] = 0;   // No right neighbor for in[0]
    end

    // Step 3: Determine `out_both`
    always @(*) begin
        // Iterate over in[0] to in[98]
        for (i = 0; i < 99; i = i + 1) begin
            // Set out_both[i] to 1 if both in[i] and in[i+1] are 1
            out_both[i] = in[i] & in[i+1];
        end
        out_both[99] = 0; // Already set in initialization
    end

    // Step 4: Determine `out_any`
    always @(*) begin
        // Iterate over in[1] to in[99]
        for (i = 1; i < 100; i = i + 1) begin
            // Set out_any[i] to 1 if either in[i] or in[i-1] is 1
            out_any[i] = in[i] | in[i-1];
        end
        out_any[0] = 0; // Already set in initialization
    end

    // Step 5: Determine `out_different`
    always @(*) begin
        // Iterate over in[0] to in[98]
        for (i = 0; i < 99; i = i + 1) begin
            // Set out_different[i] to 1 if in[i] is different from in[i+1]
            out_different[i] = in[i] ^ in[i+1];
        end
        // Wrap around for in[99] with in[0]
        out_different[99] = in[99] ^ in[0];
    end

    // Step 6: Output Assignment - Already done through `always` blocks

endmodule