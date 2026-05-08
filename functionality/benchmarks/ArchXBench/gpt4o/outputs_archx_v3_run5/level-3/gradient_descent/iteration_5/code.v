module gradient_descent_poly #(
    parameter N = 16,   // Bit-width
    parameter M = 8,    // Fractional bits
    parameter MAX_ITER = 100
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

    // FSM States
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } state_t;

    state_t state, next_state;

    // Intermediate registers and variables
    reg signed [N+M-1:0] f_prime; // Extended bit-width for fixed-point multiplication
    reg signed [N+M-1:0] product; // For alpha * f'(x)
    reg [7:0] iter_count;         // Iteration counter

    // FSM and Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            x_next <= 0;
            ready <= 0;
            iter_count <= 0;
        end else begin
            state <= next_state;

            // Iteration and calculation logic
            case (state)
                IDLE: begin
                    // Latch inputs and initialize
                    if (start) begin
                        x_next <= x;
                        iter_count <= 0;
                        ready <= 0; // Reset ready signal
                    end
                end

                CALC: begin
                    // Gradient calculation: f'(x) = ((2 * a * x) >>> M) + b
                    f_prime <= ((2 * a * x_next) >>> M) + b;

                    // Gradient descent update: x_next = x - alpha * (f'(x))
                    product <= (alpha * f_prime) >>> M;
                    x_next <= x_next - product;

                    // Increment iteration count
                    iter_count <= iter_count + 1;

                    // Debug: Display iteration and product values
                    $display("State: CALC, Iteration: %d, Product: %d", iter_count, product);

                    // Check for convergence or max iterations
                    // Fix: Adjusted threshold to account for fixed-point scaling
                    if (iter_count >= MAX_ITER || (product < 10 && product > -10)) begin
                        next_state <= DONE;
                    end
                end

                DONE: begin
                    // Output is ready
                    ready <= 1;
                    // Debug: Display when DONE state is reached
                    $display("State: DONE, Iteration: %d", iter_count);
                end
            endcase
        end
    end

    // State Transition Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start) begin
                    next_state = CALC;
                end else begin
                    next_state = IDLE;
                end
            end

            CALC: begin
                if (iter_count >= MAX_ITER || (product < 10 && product > -10)) begin
                    next_state = DONE;
                end else begin
                    next_state = CALC;
                end
            end

            DONE: begin
                if (rst) begin
                    next_state = IDLE;
                end else begin
                    next_state = DONE;
                end
            end

            default: begin
                next_state = IDLE;
            end
        endcase
    end

endmodule