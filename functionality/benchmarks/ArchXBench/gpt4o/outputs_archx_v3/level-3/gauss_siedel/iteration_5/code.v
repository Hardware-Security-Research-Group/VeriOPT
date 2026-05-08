`timescale 1ns/1ns

// Define the Gauss-Seidel Solver module
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 32,   // Configurable data width
    parameter FRAC = 16,         // Fractional bits for fixed-point
    parameter ITERATION_LIMIT = 10 // Number of iterations
)(
    input clk,
    input rst,
    input start,
    input [DATA_WIDTH-1:0] a11,
    input [DATA_WIDTH-1:0] a12,
    input [DATA_WIDTH-1:0] a21,
    input [DATA_WIDTH-1:0] a22,
    input [DATA_WIDTH-1:0] b1,
    input [DATA_WIDTH-1:0] b2,
    input [DATA_WIDTH-1:0] x1_init,
    input [DATA_WIDTH-1:0] x2_init,
    output reg [DATA_WIDTH-1:0] x1,
    output reg [DATA_WIDTH-1:0] x2,
    output reg ready
);

    // FSM State Definitions
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Registers for current and next values of x1 and x2
    reg [DATA_WIDTH-1:0] x1_curr, x2_curr;
    reg [DATA_WIDTH-1:0] x1_next, x2_next;

    // Registers and wires for fixed-point arithmetic
    wire [DATA_WIDTH-1:0] inv_a11, inv_a22;
    reg [2*DATA_WIDTH-1:0] temp_mult1, temp_mult2;
    reg [3:0] iteration_count;

    // Fix: Precompute inverses using correct fixed-point scaling
    assign inv_a11 = (1 << FRAC) / a11;
    assign inv_a22 = (1 << FRAC) / a22;

    // FSM for controlling the iterative process
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Properly reset all states and signals
            state <= IDLE;
            x1_curr <= 0;
            x2_curr <= 0;
            iteration_count <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Fix: Ensure start signal initiates computation
                    if (start) begin
                        x1_curr <= x1_init;
                        x2_curr <= x2_init;
                        iteration_count <= 0;
                        ready <= 0;
                        state <= CALC;
                    end
                end
                CALC: begin
                    // Fix: Perform iterative Gauss-Seidel calculation with correct scaling
                    temp_mult1 = (a12 * x2_curr) >>> FRAC;
                    x1_next = ((b1 - temp_mult1) * inv_a11) >>> FRAC;
                    
                    temp_mult2 = (a21 * x1_next) >>> FRAC;
                    x2_next = ((b2 - temp_mult2) * inv_a22) >>> FRAC;

                    x1_curr <= x1_next;
                    x2_curr <= x2_next;
                    iteration_count <= iteration_count + 1;

                    if (iteration_count >= ITERATION_LIMIT) begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    // Fix: Ensure outputs are correctly assigned
                    x1 <= x1_curr;
                    x2 <= x2_curr;
                    ready <= 1;
                end
            endcase
        end
    end
endmodule