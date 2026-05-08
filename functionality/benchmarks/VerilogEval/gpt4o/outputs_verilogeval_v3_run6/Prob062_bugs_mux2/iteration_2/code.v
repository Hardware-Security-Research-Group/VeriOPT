module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output       out  // Fix: Change output to a single bit
);

    // Implement the corrected multiplexer logic
    // Fix: Select the specific bit of interest based on sel
    assign out = sel ? b[0] : a[0];  // Fix: Select only the LSB of a or b based on sel

endmodule