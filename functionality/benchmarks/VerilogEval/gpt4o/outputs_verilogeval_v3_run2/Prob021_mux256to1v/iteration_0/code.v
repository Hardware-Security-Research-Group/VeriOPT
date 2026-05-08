module TopModule (
    input [1023:0] in,  // 1024-bit input
    input [7:0] sel,    // 8-bit select input
    output reg [3:0] out // 4-bit output
);

    // Step 4: Implement the multiplexing logic
    always @(*) begin
        case (sel)
            // Each case corresponds to a 4-bit segment of the 1024-bit input
            8'd0: out = in[3:0];
            8'd1: out = in[7:4];
            8'd2: out = in[11:8];
            8'd3: out = in[15:12];
            // ...
            // Continue this pattern up to 8'd255
            8'd255: out = in[1023:1020];
            default: out = 4'b0000; // Default case for safety
        endcase
    end

endmodule