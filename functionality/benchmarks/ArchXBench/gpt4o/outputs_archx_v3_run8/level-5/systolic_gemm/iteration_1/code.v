// Processing Element (PE) Module
module pe(
    input [31:0] north_in, west_in,
    input clk, rst,
    output reg [31:0] south_out, east_out,
    output reg [63:0] result
);

    // Step 1: Internal Registers
    reg [63:0] product;

    // Step 2: Multiplication and Accumulation Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 64'd0; // Initialize result on reset
        end else begin
            product <= north_in * west_in; // Compute product
            result <= result + product;    // Accumulate product into result
        end
    end

    // Step 3: Data Forwarding
    always @(posedge clk) begin
        south_out <= north_in; // Forward north_in to south_out
        east_out <= west_in;   // Forward west_in to east_out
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

    // Internal wires for data routing between PEs
    wire [31:0] south[0:3][0:3], east[0:3][0:3];

    // Step 4: Instantiate Processing Elements (PEs)
    // Row 0
    pe pe00(.north_in(b_north0), .west_in(a_west0), .clk(clk), .rst(rst), .south_out(south[0][0]), .east_out(east[0][0]), .result(result0));
    pe pe01(.north_in(b_north1), .west_in(east[0][0]), .clk(clk), .rst(rst), .south_out(south[0][1]), .east_out(east[0][1]), .result(result1));
    pe pe02(.north_in(b_north2), .west_in(east[0][1]), .clk(clk), .rst(rst), .south_out(south[0][2]), .east_out(east[0][2]), .result(result2));
    pe pe03(.north_in(b_north3), .west_in(east[0][2]), .clk(clk), .rst(rst), .south_out(south[0][3]), .east_out(east[0][3]), .result(result3));

    // Row 1
    pe pe10(.north_in(south[0][0]), .west_in(a_west1), .clk(clk), .rst(rst), .south_out(south[1][0]), .east_out(east[1][0]), .result(result4));
    pe pe11(.north_in(south[0][1]), .west_in(east[1][0]), .clk(clk), .rst(rst), .south_out(south[1][1]), .east_out(east[1][1]), .result(result5));
    pe pe12(.north_in(south[0][2]), .west_in(east[1][1]), .clk(clk), .rst(rst), .south_out(south[1][2]), .east_out(east[1][2]), .result(result6));
    pe pe13(.north_in(south[0][3]), .west_in(east[1][2]), .clk(clk), .rst(rst), .south_out(south[1][3]), .east_out(east[1][3]), .result(result7));

    // Row 2
    pe pe20(.north_in(south[1][0]), .west_in(a_west2), .clk(clk), .rst(rst), .south_out(south[2][0]), .east_out(east[2][0]), .result(result8));
    pe pe21(.north_in(south[1][1]), .west_in(east[2][0]), .clk(clk), .rst(rst), .south_out(south[2][1]), .east_out(east[2][1]), .result(result9));
    pe pe22(.north_in(south[1][2]), .west_in(east[2][1]), .clk(clk), .rst(rst), .south_out(south[2][2]), .east_out(east[2][2]), .result(result10));
    pe pe23(.north_in(south[1][3]), .west_in(east[2][2]), .clk(clk), .rst(rst), .south_out(south[2][3]), .east_out(east[2][3]), .result(result11));

    // Row 3
    pe pe30(.north_in(south[2][0]), .west_in(a_west3), .clk(clk), .rst(rst), .south_out(south[3][0]), .east_out(east[3][0]), .result(result12));
    pe pe31(.north_in(south[2][1]), .west_in(east[3][0]), .clk(clk), .rst(rst), .south_out(south[3][1]), .east_out(east[3][1]), .result(result13));
    pe pe32(.north_in(south[2][2]), .west_in(east[3][1]), .clk(clk), .rst(rst), .south_out(south[3][2]), .east_out(east[3][2]), .result(result14));
    pe pe33(.north_in(south[2][3]), .west_in(east[3][2]), .clk(clk), .rst(rst), .south_out(south[3][3]), .east_out(east[3][3]), .result(result15));

    // Step 5: Control Logic
    reg [3:0] cycle_counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cycle_counter <= 0;
            done <= 0;
        end else begin
            if (cycle_counter < 9) begin
                cycle_counter <= cycle_counter + 1;
            end
            if (cycle_counter == 8) begin
                done <= 1; // Set done signal after 9 cycles
            end
        end
    end

endmodule