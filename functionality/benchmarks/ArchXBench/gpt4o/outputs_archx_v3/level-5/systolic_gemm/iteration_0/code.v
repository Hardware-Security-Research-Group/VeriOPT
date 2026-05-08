// Step 1: Design the Processing Element (PE) Module
module pe(
    input [31:0] north_in, 
    input [31:0] west_in, 
    input clk, 
    input rst, 
    output reg [31:0] south_out, 
    output reg [31:0] east_out, 
    output reg [63:0] result
);
    // Step 1a: Implement the multiply-accumulate operation
    reg [63:0] temp_result;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            temp_result <= 0;
        end else begin
            temp_result <= temp_result + (north_in * west_in);
        end
    end
    assign result = temp_result;
    
    // Step 1b: Forward the inputs to the neighbors
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            south_out <= 0;
            east_out <= 0;
        end else begin
            south_out <= north_in;
            east_out <= west_in;
        end
    end
endmodule

// Step 2: Design the 4x4 Systolic Array Matrix Multiplier Module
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
    // Step 2a: Instantiate 16 PE modules in a 4x4 grid
    wire [31:0] a_east0, a_east1, a_east2, a_east3;
    wire [31:0] b_south0, b_south1, b_south2, b_south3;
    wire [31:0] a_east10, a_east11, a_east12, a_east13;
    wire [31:0] b_south10, b_south11, b_south12, b_south13;
    wire [31:0] a_east20, a_east21, a_east22, a_east23;
    wire [31:0] b_south20, b_south21, b_south22, b_south23;
    wire [31:0] a_east30, a_east31, a_east32, a_east33;
    wire [31:0] b_south30, b_south31, b_south32, b_south33;
    
    pe pe00(a_west0, b_north0, clk, rst, b_south00, a_east00, result0);
    pe pe01(a_west0, b_north1, clk, rst, b_south01, a_east01, result1);
    pe pe02(a_west0, b_north2, clk, rst, b_south02, a_east02, result2);
    pe pe03(a_west0, b_north3, clk, rst, b_south03, a_east03, result3);
    
    pe pe10(a_east00, b_north0, clk, rst, b_south10, a_east10, result4);
    pe pe11(a_east01, b_north1, clk, rst, b_south11, a_east11, result5);
    pe pe12(a_east02, b_north2, clk, rst, b_south12, a_east12, result6);
    pe pe13(a_east03, b_north3, clk, rst, b_south13, a_east13, result7);
    
    pe pe20(a_east10, b_south00, clk, rst, b_south20, a_east20, result8);
    pe pe21(a_east11, b_south01, clk, rst, b_south21, a_east21, result9);
    pe pe22(a_east12, b_south02, clk, rst, b_south22, a_east22, result10);
    pe pe23(a_east13, b_south03, clk, rst, b_south23, a_east23, result11);
    
    pe pe30(a_east20, b_south10, clk, rst, b_south30, a_east30, result12);
    pe pe31(a_east21, b_south11, clk, rst, b_south31, a_east31, result13);
    pe pe32(a_east22, b_south12, clk, rst, b_south32, a_east32, result14);
    pe pe33(a_east23, b_south13, clk, rst, b_south33, a_east33, result15);
    
    // Step 3: Implement the Systolic Timing
    reg [3:0] counter;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
        end else begin
            counter <= counter + 1;
        end
    end
    
    // Step 4: Implement the Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            done <= 0;
        end else if (counter == 9) begin
            done <= 1;
        end else begin
            done <= 0;
        end
    end
endmodule