module TopModule(
    input [7:0] a,  // 8-bit input a
    input [7:0] b,  // 8-bit input b
    input [7:0] c,  // 8-bit input c
    input [7:0] d,  // 8-bit input d
    output [7:0] min // 8-bit output min
);

    // Internal registers to hold intermediate minimum values
    reg [7:0] min_ab;
    reg [7:0] min_cd;

    // Step 4a: Compare inputs a and b
    always @(*) begin
        if (a < b)
            min_ab = a;
        else
            min_ab = b;
    end

    // Step 4b: Compare inputs c and d
    always @(*) begin
        if (c < d)
            min_cd = c;
        else
            min_cd = d;
    end

    // Step 4c: Compare min_ab and min_cd to find the overall minimum
    assign min = (min_ab < min_cd) ? min_ab : min_cd;

endmodule