// Step 1: Module Declaration
module TopModule (
    // Step 2: Input and Output Port Declaration
    input [1:0] A,  // 2-bit input A
    input [1:0] B,  // 2-bit input B
    output reg z    // 1-bit output z
);

// Step 3: Comparison Logic
always @(*) begin
    // Step 4: Output Assignment
    // Check if A equals B
    if (A == B) begin
        z = 1'b1;  // Assign z to 1 if A equals B
    end else begin
        z = 1'b0;  // Assign z to 0 if A does not equal B
    end
end

endmodule