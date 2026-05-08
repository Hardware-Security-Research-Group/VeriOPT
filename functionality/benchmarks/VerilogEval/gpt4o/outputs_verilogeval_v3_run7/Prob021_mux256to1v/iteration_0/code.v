module TopModule (
    input  [1023:0] in,  // 1024-bit input vector
    input  [7:0]    sel, // 8-bit select input
    output [3:0]    out  // 4-bit output
);

    // Step 2: Calculate Start Position
    // Calculate the starting bit position for the selected 4-bit segment
    wire [9:0] start_pos; // 10-bit wire to hold the start position (sel * 4)
    assign start_pos = sel * 4;

    // Step 3: Extract 4-bit Segment
    // Extract the 4-bit segment from the 1024-bit input 'in' using the calculated start position
    // and assign it to the output 'out'.
    assign out = in[start_pos +: 4]; // Using Verilog's bit slicing to select 4 bits starting from 'start_pos'

endmodule