module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16, // Total number of bits
    parameter M = 8,  // Number of fractional bits
    parameter ITER_MAX = 50  // Further increase maximum number of iterations for better convergence
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

    // Define states for the FSM
    parameter IDLE  = 3'b000;
    parameter INIT  = 3'b001;
    parameter CALC  = 3'b010;
    parameter CHECK = 3'b011;
    parameter DONE  = 3'b100;

    reg [2:0] state; // Current state of the FSM
    reg [N-1:0] y;   // Current estimate of the square root
    reg [N-1:0] y_next; // Next estimate of the square root
    reg [N-1:0] X_reg;  // Latched input X
    reg [5:0] iter_count; // Iteration counter (increased bit-width to allow more iterations)
    reg [N+M-1:0] y_extended; // Extended bit width for intermediate division calculations

    // State Machine Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
            iter_count <= 0; // Reset iteration count
            y <= 0; // Reset y
            y_next <= 0; // Reset y_next
        end else begin
            case (state)
                // Input Latching
                IDLE: begin
                    if (start) begin
                        state <= INIT;
                        X_reg <= X;
                        ready <= 0;
                    end
                end

                INIT: begin
                    // Initialize variables with a more adaptive initial guess
                    if (X == 0)
                        y <= 0;
                    else if (X < (1 << M))
                        y <= X; // Small input, use X directly
                    else
                        y <= 1 << (M/2); // General initial guess
                    iter_count <= 0;
                    state <= CALC;
                end

                // Iterative Calculation
                CALC: begin
                    // Perform Newton-Raphson iteration with extended precision
                    if (y != 0) begin
                        y_extended <= (X_reg << M) / y; // Ensure scaling is maintained
                        y_next <= (y + y_extended + 1) >> 1; // Add 1 for rounding
                    end else begin
                        y_next <= y; // Avoid division by zero
                    end
                    iter_count <= iter_count + 1;
                    state <= CHECK; // Move to CHECK state
                end

                // Separate Convergence Check
                CHECK: begin
                    // Check for convergence or iteration limit
                    if ((y == y_next) || (iter_count == ITER_MAX)) begin
                        state <= DONE;
                    end else begin
                        y <= y_next; // Update y for next iteration
                        state <= CALC; // Continue calculations
                    end
                end

                // Result Output and Ready Signal
                DONE: begin
                    sqrt_result <= y;
                    ready <= 1;
                    state <= IDLE; // Return to IDLE state
                end

            endcase
        end
    end

endmodule