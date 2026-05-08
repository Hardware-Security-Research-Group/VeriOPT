// Define the Processing Element (PE) module
// Implementation Step 1: Design the Processing Element (PE) module
module pe(
    input [31:0] north_in, 
    input [31:0] west_in, 
    input clk, 
    input rst, 
    output reg [31:0] south_out, 
    output reg [31:0] east_out, 
    output reg [63:0] result
);
    // Implementation Step 1a: Define the PE module with the given input and output ports
    reg [63:0] accumulator; // 64-bit accumulator
    
    // Implementation Step 1b: Implement the multiply-accumulate operation inside the PE
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
            south_out <= 0;
            east_out <= 0;
            result <= 0;
        end else begin
            // Multiply-accumulate operation
            accumulator <= accumulator + (north_in * west_in);
            south_out <= north_in; // Forward north_in to south_out
            east_out <= west_in; // Forward west_in to east_out
            result <= accumulator; // Assign accumulator value to result
        end
    end
endmodule

// Define the Systolic Array module
// Implementation Step 2: Design the Systolic Array module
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
    output reg [63:0] result0, 
    output reg [63:0] result1, 
    output reg [63:0] result2, 
    output reg [63:0] result3, 
    output reg [63:0] result4, 
    output reg [63:0] result5, 
    output reg [63:0] result6, 
    output reg [63:0] result7, 
    output reg [63:0] result8, 
    output reg [63:0] result9, 
    output reg [63:0] result10, 
    output reg [63:0] result11, 
    output reg [63:0] result12, 
    output reg [63:0] result13, 
    output reg [63:0] result14, 
    output reg [63:0] result15
);
    // Implementation Step 2a: Instantiate a 4x4 grid of PE modules
    wire [31:0] north_0_0, north_0_1, north_0_2, north_0_3;
    wire [31:0] north_1_0, north_1_1, north_1_2, north_1_3;
    wire [31:0] north_2_0, north_2_1, north_2_2, north_2_3;
    wire [31:0] north_3_0, north_3_1, north_3_2, north_3_3;
    
    wire [31:0] west_0_0, west_0_1, west_0_2, west_0_3;
    wire [31:0] west_1_0, west_1_1, west_1_2, west_1_3;
    wire [31:0] west_2_0, west_2_1, west_2_2, west_2_3;
    wire [31:0] west_3_0, west_3_1, west_3_2, west_3_3;
    
    wire [63:0] result_0_0, result_0_1, result_0_2, result_0_3;
    wire [63:0] result_1_0, result_1_1, result_1_2, result_1_3;
    wire [63:0] result_2_0, result_2_1, result_2_2, result_2_3;
    wire [63:0] result_3_0, result_3_1, result_3_2, result_3_3;
    
    // Implementation Step 2b: Connect the PEs in a 4x4 grid
    pe pe_0_0(north_0_0, west_0_0, clk, rst, north_1_0, west_0_1, result_0_0);
    pe pe_0_1(north_0_1, west_0_1, clk, rst, north_1_1, west_0_2, result_0_1);
    pe pe_0_2(north_0_2, west_0_2, clk, rst, north_1_2, west_0_3, result_0_2);
    pe pe_0_3(north_0_3, west_0_3, clk, rst, north_1_3, west_0_0, result_0_3);
    
    pe pe_1_0(north_1_0, west_1_0, clk, rst, north_2_0, west_1_1, result_1_0);
    pe pe_1_1(north_1_1, west_1_1, clk, rst, north_2_1, west_1_2, result_1_1);
    pe pe_1_2(north_1_2, west_1_2, clk, rst, north_2_2, west_1_3, result_1_2);
    pe pe_1_3(north_1_3, west_1_3, clk, rst, north_2_3, west_1_0, result_1_3);
    
    pe pe_2_0(north_2_0, west_2_0, clk, rst, north_3_0, west_2_1, result_2_0);
    pe pe_2_1(north_2_1, west_2_1, clk, rst, north_3_1, west_2_2, result_2_1);
    pe pe_2_2(north_2_2, west_2_2, clk, rst, north_3_2, west_2_3, result_2_2);
    pe pe_2_3(north_2_3, west_2_3, clk, rst, north_3_3, west_2_0, result_2_3);
    
    pe pe_3_0(north_3_0, west_3_0, clk, rst, north_0_0, west_3_1, result_3_0);
    pe pe_3_1(north_3_1, west_3_1, clk, rst, north_0_1, west_3_2, result_3_1);
    pe pe_3_2(north_3_2, west_3_2, clk, rst, north_0_2, west_3_3, result_3_2);
    pe pe_3_3(north_3_3, west_3_3, clk, rst, north_0_3, west_3_0, result_3_3);
    
    // Implementation Step 2c: Connect the input ports to the west and north boundary PEs
    assign west_0_0 = a_west0;
    assign west_1_0 = a_west1;
    assign west_2_0 = a_west2;
    assign west_3_0 = a_west3;
    
    assign north_0_0 = b_north0;
    assign north_0_1 = b_north1;
    assign north_0_2 = b_north2;
    assign north_0_3 = b_north3;
    
    // Implementation Step 3: Implement the control logic
    reg [3:0] cycle_counter;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_counter <= 0;
            done <= 0;
        end else begin
            if (cycle_counter == 9'd8) begin
                done <= 1;
            end else begin
                cycle_counter <= cycle_counter + 1;
                done <= 0;
            end
        end
    end
    
    // Implementation Step 4: Assign the result outputs
    assign result0 = result_0_0;
    assign result1 = result_0_1;
    assign result2 = result_0_2;
    assign result3 = result_0_3;
    assign result4 = result_1_0;
    assign result5 = result_1_1;
    assign result6 = result_1_2;
    assign result7 = result_1_3;
    assign result8 = result_2_0;
    assign result9 = result_2_1;
    assign result10 = result_2_2;
    assign result11 = result_2_3;
    assign result12 = result_3_0;
    assign result13 = result_3_1;
    assign result14 = result_3_2;
    assign result15 = result_3_3;
endmodule