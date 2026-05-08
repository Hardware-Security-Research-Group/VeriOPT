module TopModule(
    input  [7:0] a,   // 8-bit input a
    input  [7:0] b,   // 8-bit input b
    input  [7:0] c,   // 8-bit input c
    input  [7:0] d,   // 8-bit input d
    output [7:0] min  // 8-bit output min
);

    // Step 2: Intermediate Comparisons
    wire [7:0] intermediate_min1; // Wire to store min of a and b
    wire [7:0] intermediate_min2; // Wire to store min of c and d

    // Compare a and b to find the smaller value
    assign intermediate_min1 = (a < b) ? a : b;

    // Compare c and d to find the smaller value
    assign intermediate_min2 = (c < d) ? c : d;

    // Step 3: Final Comparison
    // Compare intermediate_min1 and intermediate_min2 to find the smallest value
    wire [7:0] min_value; // Wire to store the final minimum value
    assign min_value = (intermediate_min1 < intermediate_min2) ? intermediate_min1 : intermediate_min2;

    // Step 4: Output Assignment
    // Assign the min_value to the output min
    assign min = min_value;

endmodule