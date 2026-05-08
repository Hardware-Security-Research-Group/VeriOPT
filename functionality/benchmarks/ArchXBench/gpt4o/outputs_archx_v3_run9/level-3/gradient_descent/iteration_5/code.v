// Gradient Descent Module for Minimizing Quadratic Function
module gradient_descent_poly #(
    parameter N = 16,         // Bit-width of inputs and outputs
    parameter M = 8,          // Number of fractional bits in fixed-point representation
    parameter MAX_ITER = 1000 // Maximum number of iterations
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

    // Define FSM states
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Registers for computation
    reg signed [N+M-1:0] x_reg;             // Register to hold current value of x
    reg signed [N+M-1:0] f_prime;           // Register for derivative f'(x)
    reg signed [N+M-1:0] update_value;      // Register for alpha * f'(x)
    reg [15:0] iteration_count;             // Counter for iterations
    reg converged;                          // Flag for convergence

    // Convergence threshold
    localparam THRESHOLD = 1;               // Convergence threshold

    // FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset state and registers
            state <= IDLE;
            x_reg <= 0;
            iteration_count <= 0;
            converged <= 0;
            ready <= 0;
            x_next <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        x_reg <= x;          // Latch initial input x
                        iteration_count <= 0;
                        converged <= 0;
                        ready <= 0;
                        state <= CALC;
                    end
                end
                CALC: begin
                    // Compute derivative f'(x) = ((2 * a * x_reg) >>> M) + b
                    f_prime <= ((2 * a * x_reg) >>> M) + b;

                    // Calculate update value = (alpha * f_prime) >>> M
                    update_value <= (alpha * f_prime) >>> M;

                    // Update x_reg = x_reg - update_value
                    x_reg <= x_reg - update_value;

                    // Calculate absolute value of update_value
                    wire signed [N+M-1:0] abs_update_value = (update_value < 0) ? -update_value : update_value;

                    // Check for convergence using absolute value
                    iteration_count <= iteration_count + 1;
                    // Debugging: Display current state and key variables
                    $display("Iteration: %0d, x_reg: %0d, f_prime: %0d, update_value: %0d, abs_update_value: %0d", iteration_count, x_reg, f_prime, update_value, abs_update_value);
                    if (iteration_count >= MAX_ITER || abs_update_value < THRESHOLD) begin
                        converged <= 1;
                    end

                    // Transition to DONE if converged
                    if (converged) begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    // Output final result
                    x_next <= x_reg[N+M-1:M];
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

endmodule