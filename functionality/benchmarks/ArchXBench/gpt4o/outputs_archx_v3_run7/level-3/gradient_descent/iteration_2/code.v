module gradient_descent_poly #(
    parameter N = 16,          // Total bit-width, fixed to match the testbench
    parameter M = 8,           // Number of fractional bits, fixed to match the testbench
    parameter MAX_ITER = 100   // Maximum allowed iterations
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
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } state_t;
    reg state_t state;

    // Define internal registers
    reg signed [N+M-1:0] f_prime;    // Extended bit-width for intermediate calculations
    reg signed [N+M-1:0] update_term;
    reg [15:0] iter_count;           // Iteration counter

    // Implementation of the FSM
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            x_next <= 0;
            ready <= 0;
            iter_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Transition to CALC state on start signal
                    if (start) begin
                        x_next <= x;  // Latch initial x value
                        state <= CALC;
                        iter_count <= 0;
                        ready <= 0;
                    end
                end

                CALC: begin
                    // Calculate the derivative f'(x) = (2 * a * x) + b
                    f_prime <= ((2 * a * x_next) >>> M) + b;

                    // Update x_next using gradient descent: x_next = x - alpha * f'(x)
                    update_term <= (alpha * f_prime) >>> M;
                    x_next <= x_next - update_term;

                    // Iteration control
                    iter_count <= iter_count + 1;
                    if (iter_count >= MAX_ITER) begin
                        state <= DONE;
                    end

                    // Debugging: Monitor iteration count and state
                    $display("State: CALC, iter_count: %d, x_next: %d", iter_count, x_next);
                end

                DONE: begin
                    // Assert ready in DONE state
                    ready <= 1;
                    // Debugging: Output final state
                    $display("State: DONE, x_next: %d, ready: %b", x_next, ready);
                end
            endcase

            // Debugging: Monitor state transitions
            $display("FSM State: %b", state);
        end
    end
endmodule