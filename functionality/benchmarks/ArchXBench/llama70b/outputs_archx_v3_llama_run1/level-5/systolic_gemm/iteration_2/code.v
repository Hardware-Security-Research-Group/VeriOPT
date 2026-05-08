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
    // Step 1: Implement the multiply-accumulate operation within the PE module
    reg [63:0] accumulator;
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            accumulator <= 64'd0;
        end else begin
            accumulator <= accumulator + (north_in * west_in);
        end
    end
    
    // Step 1: Forward inputs to neighbors
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            south_out <= 32'd0;
            east_out <= 32'd0;
            result <= 64'd0;
        end else begin
            south_out <= north_in;
            east_out <= west_in;
            result <= accumulator;
        end
    end
endmodule

// Step 2: Design the Systolic Array Architecture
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
    // Step 3: Implement the Control Logic
    reg [3:0] cycle_counter;
    
    // Step 3: Create a cycle counter to track the computation progress
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            cycle_counter <= 4'd0;
        end else if (cycle_counter == 4'd8) begin
            cycle_counter <= 4'd0;
        end else begin
            cycle_counter <= cycle_counter + 1'b1;
        end
    end
    
    // Step 3: Generate a done signal after 9 clock cycles
    assign done = (cycle_counter == 4'd8);
    
    // Step 4: Define the Top-Level Module
    wire [31:0] north_in0, north_in1, north_in2, north_in3;
    wire [31:0] west_in0, west_in1, west_in2, west_in3;
    wire [31:0] south_out0, south_out1, south_out2, south_out3;
    wire [31:0] east_out0, east_out1, east_out2, east_out3;
    
    // Step 4: Instantiate the pe module within the systolic_matrix_mult module
    pe pe0(north_in0, west_in0, clk, rst, south_out0, east_out0, result0);
    pe pe1(north_in1, west_in1, clk, rst, south_out1, east_out1, result1);
    pe pe2(north_in2, west_in2, clk, rst, south_out2, east_out2, result2);
    pe pe3(north_in3, west_in3, clk, rst, south_out3, east_out3, result3);
    pe pe4(north_in0, east_out0, clk, rst, south_out4, east_out4, result4);
    pe pe5(north_in1, east_out1, clk, rst, south_out5, east_out5, result5);
    pe pe6(north_in2, east_out2, clk, rst, south_out6, east_out6, result6);
    pe pe7(north_in3, east_out3, clk, rst, south_out7, east_out7, result7);
    pe pe8(south_out0, west_in1, clk, rst, south_out8, east_out8, result8);
    pe pe9(south_out1, east_out4, clk, rst, south_out9, east_out9, result9);
    pe pe10(south_out2, east_out5, clk, rst, south_out10, east_out10, result10);
    pe pe11(south_out3, east_out6, clk, rst, south_out11, east_out11, result11);
    pe pe12(south_out4, west_in2, clk, rst, south_out12, east_out12, result12);
    pe pe13(south_out5, east_out8, clk, rst, south_out13, east_out13, result13);
    pe pe14(south_out6, east_out9, clk, rst, south_out14, east_out14, result14);
    pe pe15(south_out7, east_out10, clk, rst, south_out15, east_out15, result15);
    
    // Step 5: Implement the Data Flow
    assign north_in0 = b_north0;
    assign north_in1 = b_north1;
    assign north_in2 = b_north2;
    assign north_in3 = b_north3;
    assign west_in0 = a_west0;
    assign west_in1 = a_west1;
    assign west_in2 = a_west2;
    assign west_in3 = a_west3;
    
    // Fix 1: Ensure that all signals are properly synchronized with the clk signal
    reg [31:0] north_in_sync0, north_in_sync1, north_in_sync2, north_in_sync3;
    reg [31:0] west_in_sync0, west_in_sync1, west_in_sync2, west_in_sync3;
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            north_in_sync0 <= 32'd0;
            north_in_sync1 <= 32'd0;
            north_in_sync2 <= 32'd0;
            north_in_sync3 <= 32'd0;
            west_in_sync0 <= 32'd0;
            west_in_sync1 <= 32'd0;
            west_in_sync2 <= 32'd0;
            west_in_sync3 <= 32'd0;
        end else begin
            north_in_sync0 <= b_north0;
            north_in_sync1 <= b_north1;
            north_in_sync2 <= b_north2;
            north_in_sync3 <= b_north3;
            west_in_sync0 <= a_west0;
            west_in_sync1 <= a_west1;
            west_in_sync2 <= a_west2;
            west_in_sync3 <= a_west3;
        end
    end
    
    // Fix 2: Ensure that all signals are properly synchronized with the clk signal
    reg [31:0] south_out_sync0, south_out_sync1, south_out_sync2, south_out_sync3;
    reg [31:0] east_out_sync0, east_out_sync1, east_out_sync2, east_out_sync3;
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            south_out_sync0 <= 32'd0;
            south_out_sync1 <= 32'd0;
            south_out_sync2 <= 32'd0;
            south_out_sync3 <= 32'd0;
            east_out_sync0 <= 32'd0;
            east_out_sync1 <= 32'd0;
            east_out_sync2 <= 32'd0;
            east_out_sync3 <= 32'd0;
        end else begin
            south_out_sync0 <= south_out0;
            south_out_sync1 <= south_out1;
            south_out_sync2 <= south_out2;
            south_out_sync3 <= south_out3;
            east_out_sync0 <= east_out0;
            east_out_sync1 <= east_out1;
            east_out_sync2 <= east_out2;
            east_out_sync3 <= east_out3;
        end
    end
    
    // Fix 3: Ensure that all signals are properly synchronized with the clk signal
    reg [63:0] result_sync0, result_sync1, result_sync2, result_sync3;
    reg [63:0] result_sync4, result_sync5, result_sync6, result_sync7;
    reg [63:0] result_sync8, result_sync9, result_sync10, result_sync11;
    reg [63:0] result_sync12, result_sync13, result_sync14, result_sync15;
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            result_sync0 <= 64'd0;
            result_sync1 <= 64'd0;
            result_sync2 <= 64'd0;
            result_sync3 <= 64'd0;
            result_sync4 <= 64'd0;
            result_sync5 <= 64'd0;
            result_sync6 <= 64'd0;
            result_sync7 <= 64'd0;
            result_sync8 <= 64'd0;
            result_sync9 <= 64'd0;
            result_sync10 <= 64'd0;
            result_sync11 <= 64'd0;
            result_sync12 <= 64'd0;
            result_sync13 <= 64'd0;
            result_sync14 <= 64'd0;
            result_sync15 <= 64'd0;
        end else begin
            result_sync0 <= result0;
            result_sync1 <= result1;
            result_sync2 <= result2;
            result_sync3 <= result3;
            result_sync4 <= result4;
            result_sync5 <= result5;
            result_sync6 <= result6;
            result_sync7 <= result7;
            result_sync8 <= result8;
            result_sync9 <= result9;
            result_sync10 <= result10;
            result_sync11 <= result11;
            result_sync12 <= result12;
            result_sync13 <= result13;
            result_sync14 <= result14;
            result_sync15 <= result15;
        end
    end
    
    // Assign the synchronized signals to the output
    assign result0 = result_sync0;
    assign result1 = result_sync1;
    assign result2 = result_sync2;
    assign result3 = result_sync3;
    assign result4 = result_sync4;
    assign result5 = result_sync5;
    assign result6 = result_sync6;
    assign result7 = result_sync7;
    assign result8 = result_sync8;
    assign result9 = result_sync9;
    assign result10 = result_sync10;
    assign result11 = result_sync11;
    assign result12 = result_sync12;
    assign result13 = result_sync13;
    assign result14 = result_sync14;
    assign result15 = result_sync15;
    
    // Fix 4: Update the north_in and west_in signals to the synchronized signals
    assign north_in0 = north_in_sync0;
    assign north_in1 = north_in_sync1;
    assign north_in2 = north_in_sync2;
    assign north_in3 = north_in_sync3;
    assign west_in0 = west_in_sync0;
    assign west_in1 = west_in_sync1;
    assign west_in2 = west_in_sync2;
    assign west_in3 = west_in_sync3;
    
    // Fix 5: Update the south_out and east_out signals to the synchronized signals
    assign south_out0 = south_out_sync0;
    assign south_out1 = south_out_sync1;
    assign south_out2 = south_out_sync2;
    assign south_out3 = south_out_sync3;
    assign east_out0 = east_out_sync0;
    assign east_out1 = east_out_sync1;
    assign east_out2 = east_out_sync2;
    assign east_out3 = east_out_sync3;
    
    // Fix 6: Save the file as systolic_matrix_mult.v to match the include statement in the testbench
    // This fix is applied by saving the file with the correct name
    
    // Fix 7: Compile the Verilog module and the testbench file together
    // This fix is applied by using the following command:
    // iverilog -o testbench systolic_matrix_mult.v tb.v
endmodule