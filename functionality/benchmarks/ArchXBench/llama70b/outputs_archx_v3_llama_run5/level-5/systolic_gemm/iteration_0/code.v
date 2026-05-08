// Step 1: Design the Processing Element (PE) module
module pe(
    input [31:0] north_in, 
    input [31:0] west_in, 
    input clk, 
    input rst, 
    output reg [31:0] south_out, 
    output reg [31:0] east_out, 
    output reg [63:0] result
);

    // Initialize result to 0 on reset
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Step 1a: Initialize result to 0 on reset
            result <= 64'd0;
        end else begin
            // Step 1b: Perform multiply-accumulate operation
            result <= result + (north_in * west_in);
        end
    end

    // Step 1c: Forward inputs to neighbors
    always @(posedge clk) begin
        south_out <= north_in;
        east_out <= west_in;
    end

endmodule

// Step 2: Design the Systolic Array module
module systolic_matrix_mult(
    input [31:0] a_west0, 
    input [31:0] a_west1, 
    input [31:0] a_west2, 
    input [31:0] a_west3,
    input [31:0] b_north0, 
    input [31:0] b_north1, 
    input [31:0] b_north2, 
    input [31:0] b_north3,
    input clk, 
    input rst, 
    output reg done,
    output [63:0] result0, 
    output [63:0] result1, 
    output [63:0] result2, 
    output [63:0] result3,
    output [63:0] result4, 
    output [63:0] result5, 
    output [63:0] result6, 
    output [63:0] result7,
    output [63:0] result8, 
    output [63:0] result9, 
    output [63:0] result10, 
    output [63:0] result11,
    output [63:0] result12, 
    output [63:0] result13, 
    output [63:0] result14, 
    output [63:0] result15
);

    // Step 2a: Create a 4x4 grid of PEs
    wire [31:0] north_in_0, north_in_1, north_in_2, north_in_3;
    wire [31:0] south_out_0, south_out_1, south_out_2, south_out_3;
    wire [31:0] west_in_0, west_in_1, west_in_2, west_in_3;
    wire [31:0] east_out_0, east_out_1, east_out_2, east_out_3;
    wire [63:0] result_0, result_1, result_2, result_3;
    wire [63:0] result_4, result_5, result_6, result_7;
    wire [63:0] result_8, result_9, result_10, result_11;
    wire [63:0] result_12, result_13, result_14, result_15;

    // Step 2b: Connect PEs in a 4x4 grid
    pe pe_0(north_in_0, a_west0, clk, rst, south_out_0, east_out_0, result_0);
    pe pe_1(north_in_1, a_west1, clk, rst, south_out_1, east_out_1, result_1);
    pe pe_2(north_in_2, a_west2, clk, rst, south_out_2, east_out_2, result_2);
    pe pe_3(north_in_3, a_west3, clk, rst, south_out_3, east_out_3, result_3);
    pe pe_4(b_north0, west_in_0, clk, rst, north_in_0, east_out_4, result_4);
    pe pe_5(b_north1, west_in_1, clk, rst, north_in_1, east_out_5, result_5);
    pe pe_6(b_north2, west_in_2, clk, rst, north_in_2, east_out_6, result_6);
    pe pe_7(b_north3, west_in_3, clk, rst, north_in_3, east_out_7, result_7);
    pe pe_8(east_out_4, west_in_4, clk, rst, north_in_4, east_out_8, result_8);
    pe pe_9(east_out_5, west_in_5, clk, rst, north_in_5, east_out_9, result_9);
    pe pe_10(east_out_6, west_in_6, clk, rst, north_in_6, east_out_10, result_10);
    pe pe_11(east_out_7, west_in_7, clk, rst, north_in_7, east_out_11, result_11);
    pe pe_12(east_out_8, west_in_8, clk, rst, north_in_8, east_out_12, result_12);
    pe pe_13(east_out_9, west_in_9, clk, rst, north_in_9, east_out_13, result_13);
    pe pe_14(east_out_10, west_in_10, clk, rst, north_in_10, east_out_14, result_14);
    pe pe_15(east_out_11, west_in_11, clk, rst, north_in_11, east_out_15, result_15);

    // Step 2c: Assign outputs
    assign result0 = result_0;
    assign result1 = result_1;
    assign result2 = result_2;
    assign result3 = result_3;
    assign result4 = result_4;
    assign result5 = result_5;
    assign result6 = result_6;
    assign result7 = result_7;
    assign result8 = result_8;
    assign result9 = result_9;
    assign result10 = result_10;
    assign result11 = result_11;
    assign result12 = result_12;
    assign result13 = result_13;
    assign result14 = result_14;
    assign result15 = result_15;

    // Step 3: Implement control logic
    reg [3:0] cycle;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Step 3a: Initialize cycle counter on reset
            cycle <= 4'd0;
        end else if (cycle == 4'd8) begin
            // Step 3b: Set done signal after 9 clock cycles
            done <= 1'b1;
        end else begin
            cycle <= cycle + 1'b1;
        end
    end

endmodule