// Gradient Descent Module for Minimizing Quadratic Function
module gradient_descent_poly #(
    parameter n = 16, // Bit-width of inputs and outputs
    parameter m = 8   // Number of fractional bits in fixed-point representation
)(
    input clk,
    input rst,
    input start,
    input signed [n-1:0] x,
    input signed [n-1:0] alpha,
    input signed [n-1:0] a,
    input signed [n-1:0] b,
    output reg signed [n-1:0] x_next,
    output reg ready
);

    // Define FSM states
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Registers for computation
    reg signed [n+m-1:0] x_reg;             // Register to hold current value of x
    reg signed [n+m-1:0] f_prime;           // Register for derivative f'(x)
    reg signed [n+m-1:0] update_value;      // Register for alpha * f'(x)
    reg [15:0] iteration_count;             // Counter for iterations
    reg converged;                          // Flag for convergence

    // Constants
    localparam MAX_ITER = 1000;             // Maximum number of iterations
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
                    // Compute derivative f'(x) = ((2 * a * x_reg) >>> m) + b
                    f_prime <= ((2 * a * x_reg) >>> m) + b;

                    // Calculate update value = (alpha * f_prime) >>> m
                    update_value <= (alpha * f_prime) >>> m;

                    // Update x_reg = x_reg - update_value
                    x_reg <= x_reg - update_value;

                    // Check for convergence
                    iteration_count <= iteration_count + 1;
                    if (iteration_count >= MAX_ITER || (update_value < THRESHOLD && update_value > -THRESHOLD)) begin
                        converged <= 1;
                    end

                    // Transition to DONE if converged
                    if (converged) begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    // Output final result
                    x_next <= x_reg[n+m-1:m];
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

endmodule