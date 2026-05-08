// Define the Processing Element (PE) module
module pe(
    input [31:0] north_in, 
    input [31:0] west_in, 
    input clk, 
    input rst, 
    output reg [31:0] south_out, 
    output reg [31:0] east_out, 
    output reg [63:0] result
);
    // Initialize the result register to 0
    reg [63:0] temp_result;
    always @(posedge clk or posedge rst) begin
        // Reset the result register when rst is high
        if (rst) begin
            temp_result <= 0;
        end else begin
            // Perform the multiply-accumulate operation
            temp_result <= temp_result + (north_in * west_in);
        end
    end
    // Assign the result to the output
    assign result = temp_result;
    
    // Forward the inputs to the neighbors
    always @(posedge clk or posedge rst) begin
        // Reset the south_out and east_out signals when rst is high
        if (rst) begin
            south_out <= 0;
            east_out <= 0;
        end else begin
            // Forward the north_in signal to south_out
            south_out <= north_in;
            // Forward the west_in signal to east_out
            east_out <= west_in;
        end
    end
endmodule

// Define the systolic matrix multiplier module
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
    // Define the internal wires for the systolic array
    wire [31:0] a_east0, a_east1, a_east2, a_east3;
    wire [31:0] b_south0, b_south1, b_south2, b_south3;
    wire [31:0] a_east10, a_east11, a_east12, a_east13;
    wire [31:0] b_south10, b_south11, b_south12, b_south13;
    wire [31:0] a_east20, a_east21, a_east22, a_east23;
    wire [31:0] b_south20, b_south21, b_south22, b_south23;
    wire [31:0] a_east30, a_east31, a_east32, a_east33;
    wire [31:0] b_south30, b_south31, b_south32, b_south33;
    
    // Instantiate the PEs in the systolic array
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
    
    // Define the counter for the done signal
    reg [3:0] counter;
    always @(posedge clk or posedge rst) begin
        // Reset the counter when rst is high
        if (rst) begin
            counter <= 0;
        end else begin
            // Increment the counter on each clock cycle
            counter <= counter + 1;
        end
    end
    
    // Generate the done signal
    always @(posedge clk or posedge rst) begin
        // Reset the done signal when rst is high
        if (rst) begin
            done <= 0;
        end else if (counter == 9) begin
            // Set the done signal high when the counter reaches 9
            done <= 1;
        end else begin
            // Otherwise, set the done signal low
            done <= 0;
        end
    end
endmodule