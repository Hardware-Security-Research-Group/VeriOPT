module barrel_shifter #(parameter N = 16, parameter M = 4) (
    input [N-1:0] data,       // Input data word
    input [M-1:0] shamt,      // Shift amount control signal
    input dir,                // Direction control: 0 for left, 1 for right
    input arith,              // Arithmetic shift control for right shifts
    output [N-1:0] out        // Shifted output data
);

    // Wire to hold the fill bit for right arithmetic shifts
    wire fill_bit;
    assign fill_bit = (dir && arith) ? data[N-1] : 1'b0; // Fix: Correct fill bit logic for arithmetic shifts

    // Intermediate wires to hold shifted data through each stage
    wire [N-1:0] stage1, stage2, stage3, stage4; // Added stage4 for larger shifts

    // Fix: Initialize the output correctly for no shift
    assign out = data; // Initial assignment for no shift case

    // Fix: Refactor multiplexer logic to correctly handle left and right shifts

    // Stage 1: Shift by 1 bit
    generate
        genvar i;
        for (i = 0; i < N; i = i + 1) begin : stage1_shift
            assign stage1[i] = (dir == 0) ? // Left Shift
                               ((i < 1) ? 1'b0 : data[i-1]) : // Fill with 0s
                               ((i >= N-1) ? fill_bit : data[i+1]); // Right Shift
        end
    endgenerate

    // Stage 2: Shift by 2 bits
    generate
        for (i = 0; i < N; i = i + 1) begin : stage2_shift
            assign stage2[i] = (dir == 0) ? // Left Shift
                               ((i < 2) ? 1'b0 : stage1[i-2]) : // Fill with 0s
                               ((i >= N-2) ? fill_bit : stage1[i+2]); // Right Shift
        end
    endgenerate

    // Stage 3: Shift by 4 bits
    generate
        for (i = 0; i < N; i = i + 1) begin : stage3_shift
            assign stage3[i] = (dir == 0) ? // Left Shift
                               ((i < 4) ? 1'b0 : stage2[i-4]) : // Fill with 0s
                               ((i >= N-4) ? fill_bit : stage2[i+4]); // Right Shift
        end
    endgenerate

    // Stage 4: Shift by 8 bits
    generate
        for (i = 0; i < N; i = i + 1) begin : stage4_shift
            assign stage4[i] = (dir == 0) ? // Left Shift
                               ((i < 8) ? 1'b0 : stage3[i-8]) : // Fill with 0s
                               ((i >= N-8) ? fill_bit : stage3[i+8]); // Right Shift
        end
    endgenerate

    // Final output assignment considering all shift stages
    assign out = (shamt[3] ? stage4 : (shamt[2] ? stage3 : (shamt[1] ? stage2 : (shamt[0] ? stage1 : data))));

endmodule