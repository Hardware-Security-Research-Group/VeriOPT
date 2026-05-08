module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output to represent position
);

// Fix: Refine priority encoder logic to ensure correct prioritization
always @(*) begin
    // Check from most significant bit to least significant bit
    if (in[3]) begin
        pos = 2'd3;  // Fix: Most significant bit is high
    end
    else if (in[2]) begin
        pos = 2'd2;  // Fix: Second most significant bit is high
    end
    else if (in[1]) begin
        pos = 2'd1;  // Fix: Third bit is high
    end
    else if (in[0]) begin
        pos = 2'd0;  // Fix: Least significant bit is high
    end
    else begin
        pos = 2'd0;  // Fix: Default case for zero input
    end
end

endmodule