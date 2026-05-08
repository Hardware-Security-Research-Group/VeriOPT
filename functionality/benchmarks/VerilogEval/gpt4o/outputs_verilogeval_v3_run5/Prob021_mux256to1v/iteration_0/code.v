module TopModule(
    input [1023:0] in,    // 1024-bit input vector
    input [7:0] sel,      // 8-bit select signal
    output [3:0] out      // 4-bit output
);

    // Step 2: Index Calculation
    // Compute the starting index for the 4-bit slice based on the select signal
    wire [9:0] start_index;  // 10 bits to cover the full range up to 1023
    assign start_index = sel * 4;

    // Step 3: 4-bit Selection and Output Assignment
    // Extract the 4-bit slice from the input vector using the calculated start index
    assign out = in[start_index +: 4];  // Select 4 bits starting from 'start_index'

endmodule