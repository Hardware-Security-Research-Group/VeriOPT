// Fixed-point division module for performing division with scaling
module fixed_point_div #(parameter WIDTH = 32, parameter FRACTIONAL_BITS = 16) (
    input [WIDTH-1:0] dividend,
    input [WIDTH-1:0] divisor,
    output reg [WIDTH-1:0] quotient
);
    always @(*) begin
        // Perform fixed-point division
        // Scale dividend by shifting left to maintain fractional precision
        if (divisor != 0)
            quotient = (dividend << FRACTIONAL_BITS) / divisor;
        else
            quotient = 0;  // Handle division by zero case
    end
endmodule

// Main module for square root calculation using Newton-Raphson method
module sqrt_newton_raphson_fixedpoint #(parameter N = 16, parameter M = 8, parameter ITER_MAX = 20) (
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

    // Declare internal registers and wires
    reg [N-1:0] X_reg;           // Register to hold the input number
    reg [N+M-1:0] y;             // Extended register for current estimate to improve precision
    reg [N+M-1:0] next_y;        // Extended wire to calculate the next estimate
    reg [1:0] state;             // FSM state register
    reg [7:0] iteration_count;   // Iteration count register
    wire [N+M-1:0] div_result;   // Extended wire for division result
    reg done;                    // Done signal

    // Instantiate the fixed-point division module
    fixed_point_div #(N + M, M) u_div (
        .dividend({X_reg, {M{1'b0}}}),  // Shift X_reg to align with the extended precision
        .divisor(y),
        .quotient(div_result)
    );

    // Define FSM states
    localparam IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;

    // FSM and control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
            X_reg <= 0;
            y <= 0;
            iteration_count <= 0;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        X_reg <= X;
                        // Improved initial guess for y using a rough approximation
                        y <= (X == 0) ? 0 : (1 << (M / 2)) << M; // More adaptive initial guess
                        iteration_count <= 0;
                        state <= CALC;
                    end
                    ready <= 0;
                end

                CALC: begin
                    // Perform iterative calculation
                    next_y <= (y + div_result) >> 1;
                    y <= next_y;
                    iteration_count <= iteration_count + 1;

                    // Improved convergence check with adaptive iteration limit
                    if (iteration_count >= ITER_MAX || ((y - next_y) < (1 << (M-2)))) begin 
                        done <= 1;
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Output result
                    sqrt_result <= y[N+M-1:M];  // Adjust back to original width
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end
endmodule