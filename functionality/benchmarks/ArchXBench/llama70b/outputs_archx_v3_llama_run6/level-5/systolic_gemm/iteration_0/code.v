// Step 1: Define the Processing Element (PE) Module
module pe(
    input [31:0] north_in, 
    input [31:0] west_in, 
    input clk, 
    input rst, 
    output reg [31:0] south_out, 
    output reg [31:0] east_out, 
    output reg [63:0] result
);
    // Step 1a: Initialize the result register
    reg [63:0] result_reg;
    // Step 1b: Perform the multiply-accumulate operation
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            result_reg <= 0;
        end else begin
            result_reg <= result_reg + (north_in * west_in);
        end
    end
    // Step 1c: Forward the inputs to the neighboring PEs
    assign south_out = north_in;
    assign east_out = west_in;
    // Step 1d: Assign the result to the output port
    assign result = result_reg;
endmodule

// Step 2: Define the Systolic Array Module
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
    // Step 2a: Instantiate the PE modules
    wire [31:0] pe0_south_out, pe1_south_out, pe2_south_out, pe3_south_out;
    wire [31:0] pe4_south_out, pe5_south_out, pe6_south_out, pe7_south_out;
    wire [31:0] pe8_south_out, pe9_south_out, pe10_south_out, pe11_south_out;
    wire [31:0] pe12_south_out, pe13_south_out, pe14_south_out, pe15_south_out;
    wire [31:0] pe0_east_out, pe1_east_out, pe2_east_out, pe3_east_out;
    wire [31:0] pe4_east_out, pe5_east_out, pe6_east_out, pe7_east_out;
    wire [31:0] pe8_east_out, pe9_east_out, pe10_east_out, pe11_east_out;
    wire [31:0] pe12_east_out, pe13_east_out, pe14_east_out, pe15_east_out;
    // Step 2b: Implement the data flow pattern
    reg [31:0] a_west0_reg, a_west1_reg, a_west2_reg, a_west3_reg;
    reg [31:0] b_north0_reg, b_north1_reg, b_north2_reg, b_north3_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            a_west0_reg <= 0;
            a_west1_reg <= 0;
            a_west2_reg <= 0;
            a_west3_reg <= 0;
            b_north0_reg <= 0;
            b_north1_reg <= 0;
            b_north2_reg <= 0;
            b_north3_reg <= 0;
        end else begin
            a_west0_reg <= a_west0;
            a_west1_reg <= a_west1;
            a_west2_reg <= a_west2;
            a_west3_reg <= a_west3;
            b_north0_reg <= b_north0;
            b_north1_reg <= b_north1;
            b_north2_reg <= b_north2;
            b_north3_reg <= b_north3;
        end
    end
    pe pe0(a_west0_reg, b_north0_reg, clk, rst, pe0_south_out, pe0_east_out, result0);
    pe pe1(a_west1_reg, b_north1_reg, clk, rst, pe1_south_out, pe1_east_out, result1);
    pe pe2(a_west2_reg, b_north2_reg, clk, rst, pe2_south_out, pe2_east_out, result2);
    pe pe3(a_west3_reg, b_north3_reg, clk, rst, pe3_south_out, pe3_east_out, result3);
    pe pe4(pe0_east_out, b_north0_reg, clk, rst, pe4_south_out, pe4_east_out, result4);
    pe pe5(pe1_east_out, b_north1_reg, clk, rst, pe5_south_out, pe5_east_out, result5);
    pe pe6(pe2_east_out, b_north2_reg, clk, rst, pe6_south_out, pe6_east_out, result6);
    pe pe7(pe3_east_out, b_north3_reg, clk, rst, pe7_south_out, pe7_east_out, result7);
    pe pe8(pe4_east_out, b_north0_reg, clk, rst, pe8_south_out, pe8_east_out, result8);
    pe pe9(pe5_east_out, b_north1_reg, clk, rst, pe9_south_out, pe9_east_out, result9);
    pe pe10(pe6_east_out, b_north2_reg, clk, rst, pe10_south_out, pe10_east_out, result10);
    pe pe11(pe7_east_out, b_north3_reg, clk, rst, pe11_south_out, pe11_east_out, result11);
    pe pe12(pe8_east_out, b_north0_reg, clk, rst, pe12_south_out, pe12_east_out, result12);
    pe pe13(pe9_east_out, b_north1_reg, clk, rst, pe13_south_out, pe13_east_out, result13);
    pe pe14(pe10_east_out, b_north2_reg, clk, rst, pe14_south_out, pe14_east_out, result14);
    pe pe15(pe11_east_out, b_north3_reg, clk, rst, pe15_south_out, pe15_east_out, result15);
    // Step 2c: Implement the control logic
    reg [3:0] cycle_counter;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            cycle_counter <= 0;
            done <= 0;
        end else if (cycle_counter == 9) begin
            done <= 1;
        end else begin
            cycle_counter <= cycle_counter + 1;
        end
    end
    // Step 2d: Implement the reset logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            result0 <= 0;
            result1 <= 0;
            result2 <= 0;
            result3 <= 0;
            result4 <= 0;
            result5 <= 0;
            result6 <= 0;
            result7 <= 0;
            result8 <= 0;
            result9 <= 0;
            result10 <= 0;
            result11 <= 0;
            result12 <= 0;
            result13 <= 0;
            result14 <= 0;
            result15 <= 0;
        end
    end
    // Step 2e: Implement the interconnection of PEs
    assign pe4_south_out = pe0_east_out;
    assign pe5_south_out = pe1_east_out;
    assign pe6_south_out = pe2_east_out;
    assign pe7_south_out = pe3_east_out;
    assign pe8_south_out = pe4_east_out;
    assign pe9_south_out = pe5_east_out;
    assign pe10_south_out = pe6_east_out;
    assign pe11_south_out = pe7_east_out;
    assign pe12_south_out = pe8_east_out;
    assign pe13_south_out = pe9_east_out;
    assign pe14_south_out = pe10_east_out;
    assign pe15_south_out = pe11_east_out;
    // Step 2f: Implement the output logic
    assign result0 = pe0.result;
    assign result1 = pe1.result;
    assign result2 = pe2.result;
    assign result3 = pe3.result;
    assign result4 = pe4.result;
    assign result5 = pe5.result;
    assign result6 = pe6.result;
    assign result7 = pe7.result;
    assign result8 = pe8.result;
    assign result9 = pe9.result;
    assign result10 = pe10.result;
    assign result11 = pe11.result;
    assign result12 = pe12.result;
    assign result13 = pe13.result;
    assign result14 = pe14.result;
    assign result15 = pe15.result;
endmodule