module TopModule (
    input [7:0] a,   // 8-bit input a
    input [7:0] b,   // 8-bit input b
    input [7:0] c,   // 8-bit input c
    input [7:0] d,   // 8-bit input d
    output [7:0] min // 8-bit output min
);

// Step 2: Declare internal registers
reg [7:0] min_ab;   // Register to hold the minimum of a and b
reg [7:0] min_cd;   // Register to hold the minimum of c and d
reg [7:0] final_min; // Register to hold the final minimum value

// Step 3: Compare a and b
always @(*) begin
    if (a < b)
        min_ab = a;
    else
        min_ab = b;
end

// Step 4: Compare c and d
always @(*) begin
    if (c < d)
        min_cd = c;
    else
        min_cd = d;
end

// Step 5: Find the Overall Minimum
always @(*) begin
    if (min_ab < min_cd)
        final_min = min_ab;
    else
        final_min = min_cd;
end

// Step 6: Assign the Output
assign min = final_min;

endmodule