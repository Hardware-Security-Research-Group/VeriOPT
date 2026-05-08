`timescale 1ns/1ns

// Parameters and Constants
parameter MATRIX_SIZE = 4;
parameter DATA_WIDTH = 32;
parameter ACC_WIDTH = 64;

// Processing Element (PE) Module
module pe(
    input [DATA_WIDTH-1:0] north_in, west_in,
    input clk, rst,
    output reg [DATA_WIDTH-1:0] south_out, east_out,
    output reg [ACC_WIDTH-1:0] result
);

    // Internal Registers
    reg [ACC_WIDTH-1:0] accumulator;

    // Combinational Logic
    always @(*) begin
        south_out = north_in; // Forward north input to south
        east_out = west_in;   // Forward west input to east
    end

    // Sequential Logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Reset Condition
            accumulator <= 0;
            result <= 0;
        end else begin
            // Multiply-Accumulate Operation
            accumulator <= accumulator + north_in * west_in;
            result <= accumulator;
        end
    end
endmodule

// Systolic Array Top-Level Module
module systolic_matrix_mult(
    input [DATA_WIDTH-1:0] a_west0, a_west1, a_west2, a_west3,
    input [DATA_WIDTH-1:0] b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [ACC_WIDTH-1:0] result0, result1, result2, result3,
    output [ACC_WIDTH-1:0] result4, result5, result6, result7,
    output [ACC_WIDTH-1:0] result8, result9, result10, result11,
    output [ACC_WIDTH-1:0] result12, result13, result14, result15
);

    // Internal Signals for Connecting PEs
    wire [DATA_WIDTH-1:0] south[0:MATRIX_SIZE-1][0:MATRIX_SIZE-1];
    wire [DATA_WIDTH-1:0] east[0:MATRIX_SIZE-1][0:MATRIX_SIZE-1];
    wire [ACC_WIDTH-1:0] results[0:MATRIX_SIZE-1][0:MATRIX_SIZE-1];

    // PE Instantiation
    genvar i, j;
    generate
        for (i = 0; i < MATRIX_SIZE; i = i + 1) begin : row
            for (j = 0; j < MATRIX_SIZE; j = j + 1) begin : col
                pe pe_inst(
                    .north_in(j == 0 ? (i == 0 ? b_north0 : i == 1 ? b_north1 : i == 2 ? b_north2 : b_north3) : south[i][j-1]),
                    .west_in(i == 0 ? (j == 0 ? a_west0 : j == 1 ? a_west1 : j == 2 ? a_west2 : a_west3) : east[i-1][j]),
                    .clk(clk),
                    .rst(rst),
                    .south_out(south[i][j]),
                    .east_out(east[i][j]),
                    .result(results[i][j])
                );
            end
        end
    endgenerate

    // Collect Results
    assign result0 = results[0][0];
    assign result1 = results[0][1];
    assign result2 = results[0][2];
    assign result3 = results[0][3];
    assign result4 = results[1][0];
    assign result5 = results[1][1];
    assign result6 = results[1][2];
    assign result7 = results[1][3];
    assign result8 = results[2][0];
    assign result9 = results[2][1];
    assign result10 = results[2][2];
    assign result11 = results[2][3];
    assign result12 = results[3][0];
    assign result13 = results[3][1];
    assign result14 = results[3][2];
    assign result15 = results[3][3];

    // Control Logic: Cycle Counter
    integer cycle_count;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            cycle_count <= 0;
            done <= 0;
        end else begin
            if (cycle_count < 9) begin
                cycle_count <= cycle_count + 1;
                done <= 0;
            end else begin
                done <= 1; // Computation complete
            end
        end
    end
endmodule