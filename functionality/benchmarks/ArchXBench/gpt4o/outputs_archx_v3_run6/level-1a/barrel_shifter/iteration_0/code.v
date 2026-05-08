module barrel_shifter #(
    parameter N = 8,  // Data bit-width
    parameter M = 3   // Shift amount control width
)(
    input  [N-1:0] data,  // Input data word
    input  [M-1:0] shamt, // Shift amount control signal
    input          dir,   // Direction control signal (0: left, 1: right)
    input          arith, // Arithmetic shift indicator for right shift
    output [N-1:0] out    // Output shifted data
);

    // Internal wires for different stages of shifting
    wire [N-1:0] stage1, stage2, stage3;

    // Step 2: Combinational Logic for Shifting (Left and Right shifts)
    generate
        genvar i;
        for (i = 0; i < N; i = i + 1) begin : SHIFT_LOGIC
            // Step 3: Multiplexer Arrangement for Stage 1 (1-bit shift)
            assign stage1[i] = (shamt[0]) ? 
                               (dir ? ((i == N-1) ? (arith ? data[N-1] : 1'b0) : data[i+1]) : 
                                      ((i == 0)   ? 1'b0 : data[i-1])) : 
                               data[i];
        end
    endgenerate

    generate
        for (i = 0; i < N; i = i + 1) begin : STAGE2_LOGIC
            // Step 3: Multiplexer Arrangement for Stage 2 (2-bit shift)
            assign stage2[i] = (shamt[1]) ? 
                               (dir ? ((i >= N-2) ? (arith ? data[N-1] : 1'b0) : stage1[i+2]) : 
                                      ((i < 2)     ? 1'b0 : stage1[i-2])) : 
                               stage1[i];
        end
    endgenerate

    generate
        for (i = 0; i < N; i = i + 1) begin : STAGE3_LOGIC
            // Step 3: Multiplexer Arrangement for Stage 3 (4-bit shift)
            assign stage3[i] = (shamt[2]) ? 
                               (dir ? ((i >= N-4) ? (arith ? data[N-1] : 1'b0) : stage2[i+4]) : 
                                      ((i < 4)     ? 1'b0 : stage2[i-4])) : 
                               stage2[i];
        end
    endgenerate

    // Step 4 and 5: Direction Control and Final Output Assignment
    assign out = stage3;

endmodule