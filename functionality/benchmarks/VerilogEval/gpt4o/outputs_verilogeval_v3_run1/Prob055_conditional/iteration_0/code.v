module TopModule (
    input  [7:0] a,  // 8-bit input
    input  [7:0] b,  // 8-bit input
    input  [7:0] c,  // 8-bit input
    input  [7:0] d,  // 8-bit input
    output [7:0] min // 8-bit output to hold the minimum value
);

    // Internal wires to store intermediate minimum values
    wire [7:0] min_ab; // Minimum of a and b
    wire [7:0] min_cd; // Minimum of c and d

    // Step 2: Compare first pair (a and b)
    assign min_ab = (a < b) ? a : b;

    // Step 3: Compare second pair (c and d)
    assign min_cd = (c < d) ? c : d;

    // Step 4: Compare intermediate results (min_ab and min_cd)
    assign min = (min_ab < min_cd) ? min_ab : min_cd;

endmodule