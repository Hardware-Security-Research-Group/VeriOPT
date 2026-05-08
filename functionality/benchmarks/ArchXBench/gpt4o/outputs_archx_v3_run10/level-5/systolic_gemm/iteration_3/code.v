module pe(
    input [31:0] north_in,
    input [31:0] west_in,
    input clk,
    input rst,
    output reg [31:0] south_out,
    output reg [31:0] east_out,
    output reg [63:0] result
);
    // Step 1: Implement the basic multiply-accumulate operation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize the result and outputs on reset
            result <= 64'd0;
            south_out <= 32'd0;
            east_out <= 32'd0;
        end else begin
            // Perform multiply-accumulate operation
            result <= result + north_in * west_in;
            // Forward data to neighboring PEs
            south_out <= north_in;
            east_out <= west_in;
        end
    end
endmodule

module systolic_matrix_mult(
    input [31:0] a_west0, a_west1, a_west2, a_west3,
    input [31:0] b_north0, b_north1, b_north2, b_north3,
    input clk,
    input rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
    output [63:0] result4, result5, result6, result7,
    output [63:0] result8, result9, result10, result11,
    output [63:0] result12, result13, result14, result15
);
    // Step 2: Instantiate the 16 Processing Elements (PEs) in a 4x4 grid
    wire [31:0] south[0:3][0:3];
    wire [31:0] east[0:3][0:3];
    reg [3:0] cycle_count;

    // Step 3: Implement the cycle counter for control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Reset cycle count and done signal
            cycle_count <= 0;
            done <= 0;
        end else begin
            if (cycle_count < 9) begin
                cycle_count <= cycle_count + 1;
            end else begin
                done <= 1;
            end
        end
    end

    // Instantiate PEs and connect them in a systolic array
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin: row
            for (j = 0; j < 4; j = j + 1) begin: col
                // Determine north_in and west_in for each PE
                wire [31:0] north_in = (i == 0) ? (
                    (j == 0) ? b_north0 : (j == 1) ? b_north1 : (j == 2) ? b_north2 : b_north3
                ) : south[i-1][j];

                wire [31:0] west_in = (j == 0) ? (
                    (i == 0) ? a_west0 : (i == 1) ? a_west1 : (i == 2) ? a_west2 : a_west3
                ) : east[i][j-1];

                // Instantiate each PE
                pe pe_inst(
                    .north_in(north_in),
                    .west_in(west_in),
                    .clk(clk),
                    .rst(rst),
                    .south_out(south[i][j]),
                    .east_out(east[i][j]),
                    .result((i*4 + j == 0) ? result0 :
                            (i*4 + j == 1) ? result1 :
                            (i*4 + j == 2) ? result2 :
                            (i*4 + j == 3) ? result3 :
                            (i*4 + j == 4) ? result4 :
                            (i*4 + j == 5) ? result5 :
                            (i*4 + j == 6) ? result6 :
                            (i*4 + j == 7) ? result7 :
                            (i*4 + j == 8) ? result8 :
                            (i*4 + j == 9) ? result9 :
                            (i*4 + j == 10) ? result10 :
                            (i*4 + j == 11) ? result11 :
                            (i*4 + j == 12) ? result12 :
                            (i*4 + j == 13) ? result13 :
                            (i*4 + j == 14) ? result14 :
                            result15)
                );
            end
        end
    endgenerate
endmodule