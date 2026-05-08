module TopModule (
    input [1:0] A,  // 2-bit input A
    input [1:0] B,  // 2-bit input B
    output reg z    // 1-bit output z
);

// Implementation Step 3: Equality Check Logic
// Compare the 2-bit inputs A and B
always @(*) begin
    if (A == B) begin
        // Implementation Step 4: Output Assignment
        // If A equals B, set z to 1
        z = 1;
    end else begin
        // Otherwise, set z to 0
        z = 0;
    end
end

endmodule