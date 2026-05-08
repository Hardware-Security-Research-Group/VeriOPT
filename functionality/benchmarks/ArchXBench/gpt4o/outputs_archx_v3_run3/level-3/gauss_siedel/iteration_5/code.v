`timescale 1ns/1ns

// Main module: Gauss-Seidel Solver for 2x2 Linear System
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16, // Total number of bits for fixed-point representation
    parameter FRAC = 8, // Number of fractional bits in fixed-point representation
    parameter MAX_ITER = 100 // Maximum number of iterations for convergence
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

    // Internal state declaration
    reg [1:0] state;
    reg [DATA_WIDTH-1:0] x1_reg, x2_reg;
    reg [2*DATA_WIDTH-1:0] x1_next, x2_next; // Use wider registers to prevent overflow
    reg [2*DATA_WIDTH-1:0] inv_a11, inv_a22; // Ensure these are wide enough for division
    reg [7:0] iteration_count;

    // FSM state encoding
    parameter IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;

    // Step 3: Inverse Calculation with Debugging
    always @* begin
        if (a11 != 0) begin
            inv_a11 = (1 << (2 * FRAC)) / a11;
        end else begin
            inv_a11 = 0;
        end
        
        if (a22 != 0) begin
            inv_a22 = (1 << (2 * FRAC)) / a22;
        end else begin
            inv_a22 = 0;
        end
    end

    // Step 4: FSM Implementation with Debugging
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 7: Reset and Initialization
            state <= IDLE;
            x1_reg <= 0;
            x2_reg <= 0;
            iteration_count <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 4b: IDLE state logic with Initialization Checks
                    if (start) begin
                        x1_reg <= x1_init;
                        x2_reg <= x2_init;
                        iteration_count <= 0;
                        state <= CALC;
                        ready <= 0;
                    end
                end

                CALC: begin
                    // Step 4c: CALC state logic with Arithmetic Adjustments
                    // Fixed-point arithmetic for Gauss-Seidel iteration
                    x1_next = ((b1 << FRAC) - a12 * x2_reg) * inv_a11;
                    x2_next = ((b2 << FRAC) - a21 * (x1_next >> FRAC)) * inv_a22;

                    // Update registers
                    x1_reg <= x1_next[DATA_WIDTH-1:0];
                    x2_reg <= x2_next[DATA_WIDTH-1:0];

                    // Increment iteration count
                    iteration_count <= iteration_count + 1;

                    // Check for maximum iteration limit
                    if (iteration_count >= MAX_ITER) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Step 4d: DONE state logic
                    ready <= 1;
                end
            endcase
        end
    end

    // Step 6: Output Assignment with Debug Output
    always @(posedge clk) begin
        if (state == DONE) begin
            x1 <= x1_reg;
            x2 <= x2_reg;
        end
    end

endmodule