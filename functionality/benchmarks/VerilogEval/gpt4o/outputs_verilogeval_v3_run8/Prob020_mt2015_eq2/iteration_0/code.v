// Step 1: Module Declaration
module TopModule (
    input [1:0] A,  // 2-bit input A
    input [1:0] B,  // 2-bit input B
    output reg z    // 1-bit output z
);

// Step 2: Equality Comparison Logic
always @(*) begin
    // Compare the 2-bit inputs A and B
    // Step 3: Output Assignment
    if (A == B) begin
        z = 1;  // Set z to 1 if A equals B
    end else begin
        z = 0;  // Set z to 0 if A does not equal B
    end
end

endmodule // Step 4: End Module