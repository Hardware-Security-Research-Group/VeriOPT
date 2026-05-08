`timescale 1ns/1ns

// Processing Element Module
module pe (
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);
    // Step 1: Multiply-Accumulate Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 3: Reset Logic - Initialize result and outputs
            result <= 64'd0;
            south_out <= 32'd0;
            east_out <= 32'd0;
        end else begin
            // Step 1: Perform multiplication and accumulation
            result <= result + north_in * west_in;
            
            // Step 2: Data Forwarding
            south_out <= north_in;
            east_out <= west_in;
        end
    end
endmodule

// Systolic Array Top Module
module systolic_matrix_mult (
    input [31:0] a_west0, a_west1, a_west2, a_west3,
    input [31:0] b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
    output [63:0] result4, result5, result6, result7,
    output [63:0] result8, result9, result10, result11,
    output [63:0] result12, result13, result14, result15
);
    // Internal wires for connecting PEs
    wire [31:0] south_out [0:3][0:3];
    wire [31:0] east_out [0:3][0:3];
    wire [63:0] results [0:3][0:3];

    // Step 2: PE Instantiation and Interconnection
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin: row
            for (j = 0; j < 4; j = j + 1) begin: col
                pe pe_inst (
                    .clk(clk),
                    .rst(rst),
                    // Fix: Connect appropriate inputs with condition to avoid undefined wires
                    .north_in((j == 0) ? ((i == 0) ? b_north0 : south_out[i-1][j]) : south_out[i][j-1]),
                    .west_in((i == 0) ? ((j == 0) ? a_west0 : east_out[i][j-1]) : east_out[i-1][j]),
                    .south_out(south_out[i][j]),
                    .east_out(east_out[i][j]),
                    .result(results[i][j])
                );
            end
        end
    endgenerate

    // Step 3: Collect Results from PEs
    assign result0 = results[0][0];
    assign result1 = results[0][1];
    assign result2 = results[0][2];
    assign result3 = results[0][3];
    assign result4 = results[1][0];
    assign result5 = results[1][1];
    assign result6 = results[1][2];
    assign result7 = results[1][3];
    assign result8 = results[2][0];
    assign result9 = results[2][1];
    assign result10 = results[2][2];
    assign result11 = results[2][3];
    assign result12 = results[3][0];
    assign result13 = results[3][1];
    assign result14 = results[3][2];
    assign result15 = results[3][3];

    // Step 4: Control Logic - Cycle Counter and Done Signal
    reg [3:0] cycle_count;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_count <= 4'd0;
            done <= 1'b0;
        end else if (cycle_count < 4'd9) begin
            cycle_count <= cycle_count + 1;
            done <= (cycle_count == 4'd8);
        end
    end
endmodule