module TopModule(
    input [99:0] in,
    output reg [99:0] out_both,
    output reg [99:0] out_any,
    output reg [99:0] out_different
);

    // Initialize Output Vectors
    initial begin
        out_both = 100'd0;
        out_any = 100'd0;
        out_different = 100'd0;
    end

    // Implement Logic for `out_both`
    always @(*) begin
        integer i;
        out_both[99] = 1'b0;  // Since in[99] has no left neighbour
        for (i = 98; i >= 0; i = i - 1) begin
            out_both[i] = in[i] & in[i+1];
        end
    end

    // Implement Logic for `out_any`
    always @(*) begin
        integer i;
        out_any[0] = 1'b0;  // Since in[0] has no right neighbour
        for (i = 1; i < 100; i = i + 1) begin
            out_any[i] = in[i] | in[i-1];
        end
    end

    // Implement Logic for `out_different` with Fixes
    always @(*) begin
        integer i;
        // Fix: Correctly handle wrap-around for the first element
        out_different[0] = in[0] ^ in[99];  // Correct wrap-around condition
        for (i = 1; i < 100; i = i + 1) begin
            out_different[i] = in[i] ^ in[i-1];
        end
    end

endmodule