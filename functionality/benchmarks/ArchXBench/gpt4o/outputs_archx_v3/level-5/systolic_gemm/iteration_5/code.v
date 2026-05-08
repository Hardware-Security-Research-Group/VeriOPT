`timescale 1ns/1ns

// Step 1: Declare the PE Module
module pe(
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);

    // Step 2: Internal Registers
    reg [63:0] result_reg;

    // Step 3: Reset Logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            result_reg <= 64'd0;
            south_out <= 32'd0;
            east_out <= 32'd0;
        end else begin
            // Step 4: Multiply-Accumulate Logic
            result_reg <= result_reg + (north_in * west_in);
            south_out <= north_in;
            east_out <= west_in;
        end
    end

    // Assign the accumulated result to the output
    always @(posedge clk) begin
        result <= result_reg;
    end

endmodule

// Step 5: Declare the Systolic Array Module
module systolic_matrix_mult(
    input [31:0] a_west0, a_west1, a_west2, a_west3,
    input [31:0] b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
    output [63:0] result4, result5, result6, result7,
    output [63:0] result8, result9, result10, result11,
    output [63:0] result12, result13, result14, result15
);

    // Step 6: Instantiate PEs
    wire [31:0] interconnect_south [0:3][0:3];
    wire [31:0] interconnect_east [0:3][0:3];
    wire [63:0] pe_results [0:3][0:3];

    // Create a 4x4 grid of PEs
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : row
            for (j = 0; j < 4; j = j + 1) begin : col
                if (j == 0) begin
                    if (i == 0) begin
                        // Top-left corner PE
                        pe pe_inst(
                            .north_in(b_north0), 
                            .west_in(a_west0), 
                            .clk(clk), 
                            .rst(rst), 
                            .south_out(interconnect_south[i][j]), 
                            .east_out(interconnect_east[i][j]), 
                            .result(pe_results[i][j])
                        );
                    end else begin
                        // First column (excluding top-left corner)
                        pe pe_inst(
                            .north_in(b_north0), 
                            .west_in(interconnect_south[i-1][j]), 
                            .clk(clk), 
                            .rst(rst), 
                            .south_out(interconnect_south[i][j]), 
                            .east_out(interconnect_east[i][j]), 
                            .result(pe_results[i][j])
                        );
                    end
                end else begin
                    if (i == 0) begin
                        // First row (excluding top-left corner)
                        pe pe_inst(
                            .north_in(interconnect_east[i][j-1]), 
                            .west_in(a_west0), 
                            .clk(clk), 
                            .rst(rst), 
                            .south_out(interconnect_south[i][j]), 
                            .east_out(interconnect_east[i][j]), 
                            .result(pe_results[i][j])
                        );
                    end else begin
                        // All other PEs
                        pe pe_inst(
                            .north_in(interconnect_east[i][j-1]), 
                            .west_in(interconnect_south[i-1][j]), 
                            .clk(clk), 
                            .rst(rst), 
                            .south_out(interconnect_south[i][j]), 
                            .east_out(interconnect_east[i][j]), 
                            .result(pe_results[i][j])
                        );
                    end
                end
            end
        end
    endgenerate

    // Step 7: Cycle Counter
    reg [3:0] cycle_counter;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            cycle_counter <= 4'd0;
            done <= 1'b0;
        end else if (cycle_counter < 4'd9) begin
            cycle_counter <= cycle_counter + 1'b1;
        end else begin
            done <= 1'b1;
        end
    end

    // Step 9: Output Assignment
    assign result0 = pe_results[0][0];
    assign result1 = pe_results[0][1];
    assign result2 = pe_results[0][2];
    assign result3 = pe_results[0][3];
    assign result4 = pe_results[1][0];
    assign result5 = pe_results[1][1];
    assign result6 = pe_results[1][2];
    assign result7 = pe_results[1][3];
    assign result8 = pe_results[2][0];
    assign result9 = pe_results[2][1];
    assign result10 = pe_results[2][2];
    assign result11 = pe_results[2][3];
    assign result12 = pe_results[3][0];
    assign result13 = pe_results[3][1];
    assign result14 = pe_results[3][2];
    assign result15 = pe_results[3][3];

endmodule