module TopModule (
    input [7:0] a,  // 8-bit input a
    input [7:0] b,  // 8-bit input b
    input [7:0] c,  // 8-bit input c
    input [7:0] d,  // 8-bit input d
    output reg [7:0] min  // 8-bit output min
);

// Internal registers for holding intermediate minimum values
reg [7:0] min_ab;  // To store minimum of a and b
reg [7:0] min_cd;  // To store minimum of c and d

// Step 3: Comparison Operations
always @(*) begin
    // Compare a and b
    if (a < b)
        min_ab = a;
    else
        min_ab = b;
    
    // Compare c and d
    if (c < d)
        min_cd = c;
    else
        min_cd = d;
    
    // Compare min_ab and min_cd to find the overall minimum
    if (min_ab < min_cd)
        min = min_ab;
    else
        min = min_cd;
end

endmodule