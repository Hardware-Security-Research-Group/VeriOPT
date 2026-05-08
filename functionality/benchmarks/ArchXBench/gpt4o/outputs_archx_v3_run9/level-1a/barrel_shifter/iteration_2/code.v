module barrel_shifter #(
    parameter N = 16, // Updated parameter to match testbench
    parameter M = 4   // Updated parameter to match testbench
)(
    input [N-1:0] data,  // Input data to be shifted
    input [M-1:0] shamt, // Shift amount
    input dir,           // Shift direction: 0 for left, 1 for right
    input arith,         // Arithmetic shift control for right shift
    output [N-1:0] out   // Shifted output data
);

    // Intermediate wires for stage-wise shifting
    wire [N-1:0] stage0;
    wire [N-1:0] stage1;
    wire [N-1:0] stage2;
    wire [N-1:0] stage3; // Additional stage for larger shifts
    
    // Step 2: Direction Handling Logic
    // Perform the left or right shift based on the `dir` signal

    // Implementing Shifting Logic using Multiplexers
    // Stage 0 - Shift by 1
    assign stage0 = (shamt[0]) ? (dir ? 
        // Corrected repeat concatenation for arithmetic right shift
        {arith ? {data[N-1], data[N-1:1]} : {1'b0, data[N-1:1]} } 
        : {data[N-2:0], 1'b0}) : data;

    // Stage 1 - Shift by 2
    assign stage1 = (shamt[1]) ? (dir ? 
        // Corrected repeat concatenation for arithmetic right shift
        {arith ? {{2{data[N-1]}}, stage0[N-1:2]} : {2'b00, stage0[N-1:2]} } 
        : {stage0[N-3:0], 2'b00}) : stage0;

    // Stage 2 - Shift by 4
    assign stage2 = (shamt[2]) ? (dir ? 
        // Corrected repeat concatenation for arithmetic right shift
        {arith ? {{4{data[N-1]}}, stage1[N-1:4]} : {4'b0000, stage1[N-1:4]} } 
        : {stage1[N-5:0], 4'b0000}) : stage1;

    // Stage 3 - Shift by 8
    assign stage3 = (shamt[3]) ? (dir ? 
        // Corrected repeat concatenation for arithmetic right shift
        {arith ? {{8{data[N-1]}}, stage2[N-1:8]} : {8'b00000000, stage2[N-1:8]} } 
        : {stage2[N-9:0], 8'b00000000}) : stage2;

    // Step 7: Output Assignment
    assign out = stage3;

endmodule