module TopModule(
    input [7:0] a,  // 8-bit input a
    input [7:0] b,  // 8-bit input b
    input [7:0] c,  // 8-bit input c
    input [7:0] d,  // 8-bit input d
    output [7:0] min // 8-bit output min
);

    // Step 2: Compare inputs a and b to find the smaller value
    wire [7:0] min_ab = (a < b) ? a : b;

    // Step 2: Compare inputs c and d to find the smaller value
    wire [7:0] min_cd = (c < d) ? c : d;

    // Step 3: Determine the final minimum of min_ab and min_cd
    assign min = (min_ab < min_cd) ? min_ab : min_cd;

endmodule