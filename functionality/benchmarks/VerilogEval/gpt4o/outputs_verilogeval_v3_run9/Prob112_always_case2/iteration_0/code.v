module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output to represent position
);

// Step 2: Implement the priority encoder logic
always @(*) begin
    // Check each bit from highest priority to lowest
    // Step 2b and 2c: Determine position of first '1' and assign to pos
    if (in[3]) begin
        pos = 2'd3;
    end
    else if (in[2]) begin
        pos = 2'd2;
    end
    else if (in[1]) begin
        pos = 2'd1;
    end
    else if (in[0]) begin
        pos = 2'd0;
    end
    else begin
        // Step 3: Handle zero input
        pos = 2'd0;  // Default output if no '1' found
    end
end

endmodule