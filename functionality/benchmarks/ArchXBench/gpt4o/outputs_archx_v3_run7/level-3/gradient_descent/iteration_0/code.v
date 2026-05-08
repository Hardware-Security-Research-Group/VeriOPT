module gradient_descent_poly #(
    parameter n = 16,      // Total bit-width
    parameter m = 8        // Number of fractional bits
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
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } state_t;
    reg state_t state;

    // Define internal registers
    reg signed [n+m-1:0] f_prime;    // Extended bit-width for intermediate calculations
    reg signed [n+m-1:0] update_term;
    reg [15:0] iter_count;           // Iteration counter
    parameter MAX_ITER = 100;        // Maximum allowed iterations

    // Implementation of the FSM
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic: Step 8
            state <= IDLE;
            x_next <= 0;
            ready <= 0;
            iter_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // IDLE state: Step 4
                    if (start) begin
                        x_next <= x;  // Latch initial x value
                        state <= CALC;
                        iter_count <= 0;
                        ready <= 0;
                    end
                end

                CALC: begin
                    // CALC state: Step 5
                    // Calculate the derivative f'(x) = (2 * a * x) + b
                    f_prime <= ((2 * a * x_next) >>> m) + b;

                    // Update x_next using gradient descent: x_next = x - alpha * f'(x)
                    update_term <= (alpha * f_prime) >>> m;
                    x_next <= x_next - update_term;

                    // Iteration control: Step 6
                    iter_count <= iter_count + 1;
                    if (iter_count >= MAX_ITER) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // DONE state: Step 7
                    ready <= 1;
                    // Module stays in DONE state until reset
                end
            endcase
        end
    end
endmodule