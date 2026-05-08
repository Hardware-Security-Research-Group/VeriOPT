// Processing Element (PE) Module
module pe(
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);

    // Step 2: Internal Registers
    reg [63:0] accumulator;
    reg [31:0] north_data, west_data;

    // Step 3 & 4: Reset and Computation Logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Step 3: Reset Logic
            accumulator <= 64'd0;
        end else begin
            // Step 4: Computation Logic
            accumulator <= accumulator + north_in * west_in;
            south_out <= north_in;     // Forward north input to south output
            east_out <= west_in;       // Forward west input to east output
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        result = accumulator;
    end
endmodule

// Systolic Array Top-Level Module
module systolic_matrix_mult(
    input [31:0] a_west0, a_west1, a_west2, a_west3,
                 b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
                  result4, result5, result6, result7,
                  result8, result9, result10, result11,
                  result12, result13, result14, result15
);

    // Step 2: Instantiate the PEs

    // Internal wires for connecting PEs
    wire [31:0] south_wires [3:0][3:0];
    wire [31:0] east_wires [3:0][3:0];

    // Instantiate 16 PEs in a 4x4 grid
    pe pe00 (.north_in(b_north0), .west_in(a_west0), .clk(clk), .rst(rst), .south_out(south_wires[0][0]), .east_out(east_wires[0][0]), .result(result0));
    pe pe01 (.north_in(b_north1), .west_in(east_wires[0][0]), .clk(clk), .rst(rst), .south_out(south_wires[0][1]), .east_out(east_wires[0][1]), .result(result1));
    pe pe02 (.north_in(b_north2), .west_in(east_wires[0][1]), .clk(clk), .rst(rst), .south_out(south_wires[0][2]), .east_out(east_wires[0][2]), .result(result2));
    pe pe03 (.north_in(b_north3), .west_in(east_wires[0][2]), .clk(clk), .rst(rst), .south_out(south_wires[0][3]), .east_out(east_wires[0][3]), .result(result3));

    pe pe10 (.north_in(south_wires[0][0]), .west_in(a_west1), .clk(clk), .rst(rst), .south_out(south_wires[1][0]), .east_out(east_wires[1][0]), .result(result4));
    pe pe11 (.north_in(south_wires[0][1]), .west_in(east_wires[1][0]), .clk(clk), .rst(rst), .south_out(south_wires[1][1]), .east_out(east_wires[1][1]), .result(result5));
    pe pe12 (.north_in(south_wires[0][2]), .west_in(east_wires[1][1]), .clk(clk), .rst(rst), .south_out(south_wires[1][2]), .east_out(east_wires[1][2]), .result(result6));
    pe pe13 (.north_in(south_wires[0][3]), .west_in(east_wires[1][2]), .clk(clk), .rst(rst), .south_out(south_wires[1][3]), .east_out(east_wires[1][3]), .result(result7));

    pe pe20 (.north_in(south_wires[1][0]), .west_in(a_west2), .clk(clk), .rst(rst), .south_out(south_wires[2][0]), .east_out(east_wires[2][0]), .result(result8));
    pe pe21 (.north_in(south_wires[1][1]), .west_in(east_wires[2][0]), .clk(clk), .rst(rst), .south_out(south_wires[2][1]), .east_out(east_wires[2][1]), .result(result9));
    pe pe22 (.north_in(south_wires[1][2]), .west_in(east_wires[2][1]), .clk(clk), .rst(rst), .south_out(south_wires[2][2]), .east_out(east_wires[2][2]), .result(result10));
    pe pe23 (.north_in(south_wires[1][3]), .west_in(east_wires[2][2]), .clk(clk), .rst(rst), .south_out(south_wires[2][3]), .east_out(east_wires[2][3]), .result(result11));

    pe pe30 (.north_in(south_wires[2][0]), .west_in(a_west3), .clk(clk), .rst(rst), .south_out(south_wires[3][0]), .east_out(east_wires[3][0]), .result(result12));
    pe pe31 (.north_in(south_wires[2][1]), .west_in(east_wires[3][0]), .clk(clk), .rst(rst), .south_out(south_wires[3][1]), .east_out(east_wires[3][1]), .result(result13));
    pe pe32 (.north_in(south_wires[2][2]), .west_in(east_wires[3][1]), .clk(clk), .rst(rst), .south_out(south_wires[3][2]), .east_out(east_wires[3][2]), .result(result14));
    pe pe33 (.north_in(south_wires[2][3]), .west_in(east_wires[3][2]), .clk(clk), .rst(rst), .south_out(south_wires[3][3]), .east_out(east_wires[3][3]), .result(result15));

    // Step 4: Control Logic
    reg [3:0] cycle_count;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            cycle_count <= 4'd0;
            done <= 1'b0;
        end else begin
            if (cycle_count == 4'd9) begin
                done <= 1'b1;
            end else begin
                cycle_count <= cycle_count + 1'b1;
                done <= 1'b0;
            end
        end
    end

endmodule