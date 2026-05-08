`timescale 1ns/1ns

// Processing Element (PE) Module
module pe(
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);
    // Step 3: Multiply-Accumulate Logic
    always @(posedge clk) begin
        if (rst) begin
            // Step 4: Reset Logic
            result <= 64'd0;
        end else begin
            // Perform multiply-accumulate operation
            result <= result + north_in * west_in;
            // Forward inputs to neighbors
            south_out <= north_in;
            east_out <= west_in;
        end
    end
endmodule

// Systolic Array 4x4 Matrix Multiplier Module
module systolic_matrix_mult(
    input [31:0] a_west0, a_west1, a_west2, a_west3,
    input [31:0] b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
                  result4, result5, result6, result7,
                  result8, result9, result10, result11,
                  result12, result13, result14, result15
);

    // Step 6: Instantiate Processing Elements
    wire [31:0] south_out[0:3][0:3], east_out[0:3][0:3];
    wire [63:0] res[0:3][0:3];

    // Instantiate 4x4 grid of PEs
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : rows
            for (j = 0; j < 4; j = j + 1) begin : cols
                pe pe_inst(
                    .north_in((i == 0) ? b_north0 : south_out[i-1][j]),
                    .west_in((j == 0) ? a_west0 : east_out[i][j-1]),
                    .clk(clk),
                    .rst(rst),
                    .south_out(south_out[i][j]),
                    .east_out(east_out[i][j]),
                    .result(res[i][j])
                );
            end
        end
    endgenerate

    // Step 9: Output Assignment
    assign result0 = res[0][0];
    assign result1 = res[0][1];
    assign result2 = res[0][2];
    assign result3 = res[0][3];
    assign result4 = res[1][0];
    assign result5 = res[1][1];
    assign result6 = res[1][2];
    assign result7 = res[1][3];
    assign result8 = res[2][0];
    assign result9 = res[2][1];
    assign result10 = res[2][2];
    assign result11 = res[2][3];
    assign result12 = res[3][0];
    assign result13 = res[3][1];
    assign result14 = res[3][2];
    assign result15 = res[3][3];

    // Step 8: Control Logic
    reg [3:0] cycle_count;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_count <= 4'd0;
            done <= 1'b0;
        end else if (cycle_count == 4'd9) begin
            // Fix: Correct the cycle count to 9 for computation completion
            done <= 1'b1;
        end else begin
            cycle_count <= cycle_count + 1;
            done <= 1'b0;
        end
    end

endmodule