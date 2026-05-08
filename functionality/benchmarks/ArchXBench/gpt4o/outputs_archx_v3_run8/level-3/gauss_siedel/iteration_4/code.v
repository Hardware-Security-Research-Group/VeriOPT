`timescale 1ns/1ns

// Parameterized reciprocal module to compute fixed-point reciprocal
module reciprocal #(parameter DATA_WIDTH = 16, parameter FRAC = 8) (
    input [DATA_WIDTH-1:0] a,
    output [DATA_WIDTH-1:0] reciprocal
);
    // Fix: Improve handling of small values to prevent underflow
    assign reciprocal = (a > (1 << FRAC)) ? ((1 << (2 * FRAC)) / a) : 0;
endmodule

// Main module for Gauss-Seidel Solver for 2x2 Linear System
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16,
    parameter FRAC = 8,
    parameter MAX_ITERATIONS = 100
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

    // FSM State Declaration
    typedef enum reg [1:0] {IDLE, CALC, DONE} state_t;
    state_t state;

    // Registers for Fixed-Point Arithmetic
    reg [DATA_WIDTH-1:0] x1_current, x2_current;
    reg [DATA_WIDTH-1:0] x1_next, x2_next;
    wire [DATA_WIDTH-1:0] inv_a11, inv_a22;

    // Intermediate Calculation Wires
    reg [2*DATA_WIDTH-1:0] mul_a12_x2, mul_a21_x1_next;
    reg [2*DATA_WIDTH-1:0] b1_sub, b2_sub; // Extended bit-width for precision

    // Iteration Counter
    reg [7:0] iteration_count;

    // Instantiate reciprocal modules for precomputing inverses
    reciprocal #(DATA_WIDTH, FRAC) inv_a11_calc (.a(a11), .reciprocal(inv_a11));
    reciprocal #(DATA_WIDTH, FRAC) inv_a22_calc (.a(a22), .reciprocal(inv_a22));

    // FSM and Arithmetic Implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset Logic: Initialize all registers
            state <= IDLE;
            x1_current <= 0;
            x2_current <= 0;
            ready <= 0;
            iteration_count <= 0;
            x1 <= 0;  // Ensure outputs are reset
            x2 <= 0;  // Ensure outputs are reset
        end else begin
            case (state)
                IDLE: begin
                    // Ensure proper FSM transition with start
                    if (start) begin
                        x1_current <= x1_init;
                        x2_current <= x2_init;
                        iteration_count <= 0;
                        ready <= 0;
                        state <= CALC;
                    end
                end

                CALC: begin
                    // Perform the Gauss-Seidel Iterations with intermediate debugging
                    mul_a12_x2 = a12 * x2_current;
                    b1_sub = b1 - (mul_a12_x2 >> FRAC);
                    x1_next = (b1_sub * inv_a11) >> FRAC;

                    mul_a21_x1_next = a21 * x1_next;
                    b2_sub = b2 - (mul_a21_x1_next >> FRAC);
                    x2_next = (b2_sub * inv_a22) >> FRAC;

                    x1_current <= x1_next;
                    x2_current <= x2_next;
                    iteration_count <= iteration_count + 1;

                    // Check for completion
                    if (iteration_count >= MAX_ITERATIONS) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Output final values and assert the 'ready' flag
                    x1 <= x1_current;
                    x2 <= x2_current;
                    ready <= 1;
                    // Properly handle IDLE transition after DONE
                    if (!start) begin
                        state <= IDLE; // Wait for reset or new start
                    end
                end

            endcase
        end
    end
endmodule