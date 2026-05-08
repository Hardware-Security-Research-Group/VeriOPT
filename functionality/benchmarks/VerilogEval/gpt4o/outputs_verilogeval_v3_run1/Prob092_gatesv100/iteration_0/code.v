module TopModule(
    input [99:0] in,
    output reg [99:0] out_both,
    output reg [99:0] out_any,
    output reg [99:0] out_different
);

    // Step 1: Calculate out_both
    always @(*) begin
        integer i;
        for (i = 0; i < 99; i = i + 1) begin
            // Check if both in[i] and in[i+1] are 1
            out_both[i] = in[i] & in[i+1];
        end
        // Set out_both[99] to 0 as specified
        out_both[99] = 0;
    end

    // Step 2: Calculate out_any
    always @(*) begin
        integer i;
        for (i = 1; i < 100; i = i + 1) begin
            // Check if either in[i] or in[i-1] is 1
            out_any[i] = in[i] | in[i-1];
        end
        // Set out_any[0] to 0 as specified
        out_any[0] = 0;
    end

    // Step 3: Calculate out_different
    always @(*) begin
        integer i;
        for (i = 0; i < 100; i = i + 1) begin
            // Check if in[i] is different from its left neighbor
            if (i == 99) begin
                // Wrap around case
                out_different[i] = in[i] ^ in[0];
            end else begin
                out_different[i] = in[i] ^ in[i+1];
            end
        end
    end

endmodule