`timescale 1ns/1ns

// Define the Processing Element (PE) Module
module pe(
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);
    // Step 1: Internal Registers
    reg [63:0] accumulator;

    // Step 3: Synchronous Block
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset accumulator
            accumulator <= 64'd0;
        end else begin
            // Perform multiply-accumulate operation
            accumulator <= accumulator + (north_in * west_in);
        end
    end

    // Step 4: Data Forwarding
    always @(posedge clk) begin
        south_out <= north_in;
        east_out <= west_in;
    end

    // Assign result to the accumulator
    always @(posedge clk) begin
        result <= accumulator;
    end
endmodule

// Define the Systolic Array Top-Level Module
module systolic_matrix_mult(
    input [31:0] a_west0, a_west1, a_west2, a_west3,
    input [31:0] b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
                  result4, result5, result6, result7,
                  result8, result9, result10, result11,
                  result12, result13, result14, result15
);

    // Declare wires for interconnections between PEs
    wire [31:0] north_in[3:0][3:0];
    wire [31:0] west_in[3:0][3:0];
    wire [31:0] south_out[3:0][3:0];
    wire [31:0] east_out[3:0][3:0];

    // Step 2: Instantiate Processing Elements
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : row
            for (j = 0; j < 4; j = j + 1) begin : col
                pe pe_inst(
                    .north_in(north_in[i][j]),
                    .west_in(west_in[i][j]),
                    .clk(clk),
                    .rst(rst),
                    .south_out(south_out[i][j]),
                    .east_out(east_out[i][j]),
                    .result(result[i * 4 + j])
                );
            end
        end
    endgenerate

    // Connect inputs and outputs to PEs
    // North inputs
    assign north_in[0][0] = b_north0;  // First column
    assign north_in[0][1] = b_north1;
    assign north_in[0][2] = b_north2;
    assign north_in[0][3] = b_north3;
    
    // West inputs
    assign west_in[0][0] = a_west0;  // First row
    assign west_in[1][0] = a_west1;
    assign west_in[2][0] = a_west2;
    assign west_in[3][0] = a_west3;

    // Internal connections for data forwarding
    generate
        for (i = 0; i < 4; i = i + 1) begin : row_conn
            for (j = 0; j < 4; j = j + 1) begin : col_conn
                if (i < 3) assign north_in[i+1][j] = south_out[i][j];
                if (j < 3) assign west_in[i][j+1] = east_out[i][j];
            end
        end
    endgenerate

    // Step 3: Control Logic and Timing
    reg [3:0] cycle_counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_counter <= 4'd0;
            done <= 1'b0;
        end else begin
            if (cycle_counter < 4'd9) begin
                cycle_counter <= cycle_counter + 4'd1;
            end else begin
                done <= 1'b1;
            end
        end
    end

endmodule