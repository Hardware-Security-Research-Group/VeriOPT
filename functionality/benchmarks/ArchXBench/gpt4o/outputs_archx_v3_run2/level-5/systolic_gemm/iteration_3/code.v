// Define the Processing Element (PE) module
module pe(
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);
    // Implement the multiply-accumulate logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 64'd0; // Reset result to 0
        end else begin
            result <= result + north_in * west_in; // Accumulate result
        end
    end
    
    // Forward inputs to neighbors
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            south_out <= 32'd0; // Reset forwarding data
            east_out <= 32'd0;
        end else begin
            south_out <= north_in; // Forward north input to south
            east_out <= west_in;   // Forward west input to east
        end
    end
endmodule

// Define the Systolic Array Matrix Multiplier module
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

    // Declare wires for connecting PEs
    wire [31:0] south[3:0][3:0];
    wire [31:0] east[3:0][3:0];
    
    // Declare internal signals to hold results
    reg [63:0] results[3:0][3:0];
    
    // Instantiate 4x4 grid of PEs
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : row
            for (j = 0; j < 4; j = j + 1) begin : col
                pe pe_inst (
                    // Corrected to ensure proper input connections
                    .north_in((i == 0) ? (j == 0 ? b_north0 : (j == 1 ? b_north1 : (j == 2 ? b_north2 : b_north3))) : south[i-1][j]),
                    .west_in((j == 0) ? (i == 0 ? a_west0 : (i == 1 ? a_west1 : (i == 2 ? a_west2 : a_west3))) : east[i][j-1]),
                    .clk(clk),
                    .rst(rst),
                    .south_out(south[i][j]),
                    .east_out(east[i][j]),
                    .result(results[i][j])
                );
            end
        end
    endgenerate

    // Assign results to output ports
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
    
    // Control Logic: Cycle counter
    reg [3:0] cycle_count;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_count <= 4'd0; // Reset cycle counter
            done <= 1'b0; // Reset done signal
        end else if (cycle_count < 4'd9) begin
            cycle_count <= cycle_count + 1'd1; // Increment cycle counter
            done <= 1'b0;
        end else begin
            done <= 1'b1; // Set done signal after 9 cycles
        end
    end
    
endmodule