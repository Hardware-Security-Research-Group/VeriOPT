module gradient_descent_poly #(
    parameter N = 16,  // Bit-width for inputs and outputs
    parameter M = 8,   // Number of fractional bits
    parameter MAX_ITER = 10 // Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input signed [N-1:0] x,
    input signed [N-1:0] alpha,
    input signed [N-1:0] a,
    input signed [N-1:0] b,
    output reg signed [N-1:0] x_next,
    output reg ready
);

// FSM State Definitions
parameter IDLE = 2'd0,
          CALC = 2'd1,
          DONE = 2'd2;

// Registers and Wires
reg signed [N-1:0] x_reg; // Store current x
reg signed [N+M-1:0] f_x_derivative; // Extended bit-width for derivative
reg signed [N+M-1:0] alpha_f_x_derivative; // Intermediate product
reg [1:0] state; // FSM state
integer iteration_count; // Iteration counter

// Initialization and Reset Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Ensure all registers are reset
        x_reg <= 0;
        x_next <= 0;
        f_x_derivative <= 0;
        alpha_f_x_derivative <= 0;
        state <= IDLE;
        ready <= 0;
        iteration_count <= 0;
    end else begin
        case (state)
            // IDLE State
            IDLE: begin
                ready <= 0;
                if (start) begin
                    x_reg <= x; // Latch input x
                    iteration_count <= 0; // Reset iteration count
                    state <= CALC;
                    // Debug: Print transition to CALC
                    $display("Transition to CALC state, x_reg: %d", x_reg);
                end
            end

            // CALC State
            CALC: begin
                // Derivative Calculation
                f_x_derivative <= ((2 * a * x_reg) >>> M) + b;

                // Gradient Descent Update
                alpha_f_x_derivative <= (alpha * f_x_derivative) >>> M;
                x_reg <= x_reg - alpha_f_x_derivative; // Update x_reg for next iteration
                x_next <= x_reg;

                iteration_count <= iteration_count + 1;

                // Debug: Print state, iteration count, and x_next
                $display("State: CALC, Iteration: %d, x_reg: %d, x_next: %d", iteration_count, x_reg, x_next);

                // Check for convergence or max iterations
                if (iteration_count >= MAX_ITER) begin
                    state <= DONE;
                    // Debug: Print transition to DONE
                    $display("Transition to DONE state");
                end
            end

            // DONE State
            DONE: begin
                ready <= 1;
                // Debug: Print completion
                $display("State: DONE, x_next: %d", x_next);
                // Stay in DONE until reset
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule