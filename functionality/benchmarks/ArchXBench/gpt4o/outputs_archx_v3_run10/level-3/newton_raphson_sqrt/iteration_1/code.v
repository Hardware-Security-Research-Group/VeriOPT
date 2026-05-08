module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16,   // Total bit-width (Updated to match testbench)
    parameter M = 8,    // Number of fractional bits (Updated to match testbench)
    parameter ITER_MAX = 16  // Maximum number of iterations (Defined to match testbench)
)(
    input clk,           // Clock signal
    input rst,           // Reset signal
    input start,         // Start signal
    input [N-1:0] X,     // Input for square root calculation
    output reg [N-1:0] sqrt_result, // Output of calculated square root
    output reg ready     // Ready signal
);

    // FSM State Definitions
    parameter IDLE = 2'b00, INIT = 2'b01, CALC = 2'b10, DONE = 2'b11;
    
    // Internal Registers
    reg [N-1:0] X_reg;       // Register to store input X
    reg [N-1:0] y_n;         // Current approximation of the square root
    reg [N-1:0] next_y_n;    // Next approximation of the square root
    reg [1:0] state;         // Current state of the FSM
    reg [3:0] iteration_count; // Counter for iterations

    // Input Latching and Iterative Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset Logic
            state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
            X_reg <= 0;
            y_n <= 0;
            next_y_n <= 0;
            iteration_count <= 0;
        end else begin
            case (state)
                // FSM Design - IDLE State
                IDLE: begin
                    ready <= 0;
                    if (start) begin
                        state <= INIT;
                    end
                end

                // FSM Design - INIT State
                INIT: begin
                    X_reg <= X;
                    y_n <= X >> 1; // Initial approximation (can be optimized)
                    iteration_count <= 0;
                    state <= CALC;
                end

                // FSM Design - CALC State
                CALC: begin
                    // Newton-Raphson iteration: yₙ₊₁ = (yₙ + (X / yₙ)) / 2
                    next_y_n <= (y_n + ((X_reg << M) / y_n)) >> 1;
                    
                    // Check for convergence
                    if (y_n == next_y_n || iteration_count >= ITER_MAX) begin
                        state <= DONE;
                    end else begin
                        y_n <= next_y_n;
                        iteration_count <= iteration_count + 1;
                    end
                end

                // FSM Design - DONE State
                DONE: begin
                    sqrt_result <= y_n;
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end
endmodule