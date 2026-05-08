module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,       // Input data word
    input [M-1:0] shamt,      // Shift amount control signal
    input dir,                // Direction control: 0 for left, 1 for right
    input arith,              // Arithmetic shift control for right shifts
    output [N-1:0] out        // Shifted output data
);

    // Wire to hold the fill bit for right arithmetic shifts
    wire fill_bit;
    assign fill_bit = (dir && arith) ? data[N-1] : 1'b0; // Step 2: Calculate Fill Bit

    // Intermediate wires to hold shifted data through each stage
    wire [N-1:0] stage1, stage2, stage3;

    // Step 3: Multiplexer Structure for Shifting
    // Stage 1: Shift by 1 bit
    generate
        genvar i;
        for (i = 0; i < N; i = i + 1) begin : stage1_shift
            assign stage1[i] = (dir == 0) ? // Left Shift
                               ((i < shamt[0]) ? 1'b0 : data[i-shamt[0]]) : // Fill with 0s
                               ((i >= N-shamt[0]) ? fill_bit : data[i+shamt[0]]); // Right Shift
        end
    endgenerate

    // Stage 2: Shift by 2 bits
    generate
        for (i = 0; i < N; i = i + 1) begin : stage2_shift
            assign stage2[i] = (dir == 0) ? // Left Shift
                               ((i < shamt[1]) ? 1'b0 : stage1[i-shamt[1]]) : // Fill with 0s
                               ((i >= N-shamt[1]) ? fill_bit : stage1[i+shamt[1]]); // Right Shift
        end
    endgenerate

    // Stage 3: Shift by 4 bits
    generate
        for (i = 0; i < N; i = i + 1) begin : stage3_shift
            assign stage3[i] = (dir == 0) ? // Left Shift
                               ((i < shamt[2]) ? 1'b0 : stage2[i-shamt[2]]) : // Fill with 0s
                               ((i >= N-shamt[2]) ? fill_bit : stage2[i+shamt[2]]); // Right Shift
        end
    endgenerate

    // Step 6: Generate Output
    assign out = stage3;

endmodule