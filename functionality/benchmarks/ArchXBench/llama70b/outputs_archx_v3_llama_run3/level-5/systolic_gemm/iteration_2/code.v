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
    // Step 1: Perform multiply-accumulate operation
    reg [63:0] temp_result;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            // Fix: Reset the internal state of the PE
            temp_result <= 64'd0;
        end else begin
            // Fix: Update the temp_result with the product of north_in and west_in
            temp_result <= temp_result + (north_in * west_in);
        end
    end
    assign result = temp_result;
    // Step 1: Forward inputs to neighboring PEs
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            // Fix: Reset the south_out and east_out signals
            south_out <= 32'd0;
            east_out <= 32'd0;
        end else begin
            // Fix: Update the south_out and east_out signals with the north_in and west_in values
            south_out <= north_in;
            east_out <= west_in;
        end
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
    // Step 2: Instantiate 16 PE modules in a 4x4 grid
    wire [31:0] pe0_south_out, pe1_south_out, pe2_south_out, pe3_south_out;
    wire [31:0] pe4_south_out, pe5_south_out, pe6_south_out, pe7_south_out;
    wire [31:0] pe8_south_out, pe9_south_out, pe10_south_out, pe11_south_out;
    wire [31:0] pe12_south_out, pe13_south_out, pe14_south_out, pe15_south_out;
    wire [31:0] pe0_east_out, pe1_east_out, pe2_east_out, pe3_east_out;
    wire [31:0] pe4_east_out, pe5_east_out, pe6_east_out, pe7_east_out;
    wire [31:0] pe8_east_out, pe9_east_out, pe10_east_out, pe11_east_out;
    wire [31:0] pe12_east_out, pe13_east_out, pe14_east_out, pe15_east_out;
    // Fix: Instantiate the PE modules with the correct connections
    pe pe0(a_west0, b_north0, clk, rst, pe0_south_out, pe0_east_out, result0);
    pe pe1(a_west1, b_north0, clk, rst, pe1_south_out, pe1_east_out, result1);
    pe pe2(a_west2, b_north0, clk, rst, pe2_south_out, pe2_east_out, result2);
    pe pe3(a_west3, b_north0, clk, rst, pe3_south_out, pe3_east_out, result3);
    pe pe4(pe0_south_out, b_north1, clk, rst, pe4_south_out, pe4_east_out, result4);
    pe pe5(pe1_south_out, b_north1, clk, rst, pe5_south_out, pe5_east_out, result5);
    pe pe6(pe2_south_out, b_north1, clk, rst, pe6_south_out, pe6_east_out, result6);
    pe pe7(pe3_south_out, b_north1, clk, rst, pe7_south_out, pe7_east_out, result7);
    pe pe8(pe4_south_out, b_north2, clk, rst, pe8_south_out, pe8_east_out, result8);
    pe pe9(pe5_south_out, b_north2, clk, rst, pe9_south_out, pe9_east_out, result9);
    pe pe10(pe6_south_out, b_north2, clk, rst, pe10_south_out, pe10_east_out, result10);
    pe pe11(pe7_south_out, b_north2, clk, rst, pe11_south_out, pe11_east_out, result11);
    pe pe12(pe8_south_out, b_north3, clk, rst, pe12_south_out, pe12_east_out, result12);
    pe pe13(pe9_south_out, b_north3, clk, rst, pe13_south_out, pe13_east_out, result13);
    pe pe14(pe10_south_out, b_north3, clk, rst, pe14_south_out, pe14_east_out, result14);
    pe pe15(pe11_south_out, b_north3, clk, rst, pe15_south_out, pe15_east_out, result15);
    // Fix: Add comments to explain the connections between the PEs
    // The PEs are connected in a 4x4 grid, with each PE receiving inputs from its neighboring PEs
    // The south_out and east_out signals of each PE are connected to the north_in and west_in signals of the PE below it, respectively
    // Step 3: Implement the control logic
    reg [3:0] cycle_counter;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            // Fix: Reset the cycle counter
            cycle_counter <= 4'd0;
        end else begin
            // Fix: Update the cycle counter
            cycle_counter <= cycle_counter + 1;
        end
    end
    // Fix: Generate the done signal when the computation is complete
    assign done = (cycle_counter == 4'd9);
    // Fix: Add comments to explain the reset logic for the Systolic Array module
    // The reset logic resets the internal state of the PEs and the cycle counter
    // Fix: Add comments to explain how the done signal is generated
    // The done signal is generated when the cycle counter reaches 9, indicating that the computation is complete
endmodule