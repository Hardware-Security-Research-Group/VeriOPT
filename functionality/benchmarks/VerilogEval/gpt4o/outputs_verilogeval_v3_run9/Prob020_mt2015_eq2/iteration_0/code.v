module TopModule (
    input [1:0] A, // Step 1: Define input ports - A is a 2-bit input
    input [1:0] B, // Step 1: Define input ports - B is a 2-bit input
    output reg z   // Step 1: Define output port - z is a 1-bit output
);

// Step 2: Internal Logic
// Implement comparison logic to check if A equals B
always @(*) begin
    if (A == B) // Compare A and B
        z = 1;  // Step 3: Output Assignment - If A equals B, set z to 1
    else
        z = 0;  // Step 3: Output Assignment - Otherwise, set z to 0
end

endmodule