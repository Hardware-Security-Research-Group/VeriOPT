module TopModule(
    input [7:0] a,
    input [7:0] b,
    input [7:0] c,
    input [7:0] d,
    output reg [7:0] min
);

    // Step 1: Compare a and b, store the smaller value in min_ab
    reg [7:0] min_ab;
    always @(*) begin
        if (a < b) 
            min_ab = a;
        else 
            min_ab = b;
    end

    // Step 2: Compare c and d, store the smaller value in min_cd
    reg [7:0] min_cd;
    always @(*) begin
        if (c < d)
            min_cd = c;
        else
            min_cd = d;
    end

    // Step 3: Compare min_ab and min_cd, assign the smallest to the output min
    always @(*) begin
        if (min_ab < min_cd)
            min = min_ab;
        else
            min = min_cd;
    end

endmodule