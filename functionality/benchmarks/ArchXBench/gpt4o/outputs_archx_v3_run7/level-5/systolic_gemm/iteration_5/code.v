// Processing Element (PE) Module
module pe(
    input [31:0] north_in, 
    input [31:0] west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);

    // Internal register for accumulation
    reg [63:0] acc;

    // Initialize the accumulator on reset and perform operations on clock edge
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset accumulator
            acc <= 64'd0;
        end else begin
            // Multiply-accumulate operation
            acc <= acc + (north_in * west_in);
        end
    end

    // Assign outputs for south and east direction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            south_out <= 32'd0;
            east_out <= 32'd0;
        end else begin
            // Forward inputs to neighbors
            south_out <= north_in;
            east_out <= west_in;
        end
    end

    // Continuously assign result accumulator to result output
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 64'd0;
        end else begin
            result <= acc;
        end
    end

endmodule

// Systolic Array Module
module systolic_matrix_mult(
    input [31:0] a_west0, a_west1, a_west2, a_west3,
    input [31:0] b_north0, b_north1, b_north2, b_north3,
    input clk, rst,
    output reg done,
    output [63:0] result0, result1, result2, result3,
    output [63:0] result4, result5, result6, result7,
    output [63:0] result8, result9, result10, result11,
    output [63:0] result12, result13, result14, result15
);

    // Internal wires for interconnecting PEs
    wire [31:0] south_out[3:0][3:0];
    wire [31:0] east_out[3:0][3:0];

    // Instantiate the 4x4 grid of Processing Elements
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin: row
            for (j = 0; j < 4; j = j + 1) begin: col
                pe pe_inst (
                    // Fix: Correctly connect initial inputs from a_west and b_north to the first row and column
                    .north_in((i == 0) ? (j == 0 ? b_north0 : (j == 1 ? b_north1 : (j == 2 ? b_north2 : b_north3))) : south_out[i-1][j]),
                    .west_in((j == 0) ? (i == 0 ? a_west0 : (i == 1 ? a_west1 : (i == 2 ? a_west2 : a_west3))) : east_out[i][j-1]),
                    .clk(clk),
                    .rst(rst),
                    .south_out(south_out[i][j]),
                    .east_out(east_out[i][j]),
                    .result((i*4+j) == 0 ? result0 :
                            (i*4+j) == 1 ? result1 :
                            (i*4+j) == 2 ? result2 :
                            (i*4+j) == 3 ? result3 :
                            (i*4+j) == 4 ? result4 :
                            (i*4+j) == 5 ? result5 :
                            (i*4+j) == 6 ? result6 :
                            (i*4+j) == 7 ? result7 :
                            (i*4+j) == 8 ? result8 :
                            (i*4+j) == 9 ? result9 :
                            (i*4+j) == 10 ? result10 :
                            (i*4+j) == 11 ? result11 :
                            (i*4+j) == 12 ? result12 :
                            (i*4+j) == 13 ? result13 :
                            (i*4+j) == 14 ? result14 :
                            result15)
                );
            end
        end
    endgenerate

    // Control logic for 'done' signal
    reg [3:0] cycle_count;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_count <= 4'd0;
            done <= 1'b0;
        end else if (cycle_count == 4'd9) begin // Fix: Correct cycle count condition to 9
            done <= 1'b1;
        end else begin
            cycle_count <= cycle_count + 1;
        end
    end

endmodule