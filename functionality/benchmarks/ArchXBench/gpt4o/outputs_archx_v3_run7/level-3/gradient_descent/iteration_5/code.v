module gradient_descent_poly #(
    parameter N = 16,          // Total bit-width
    parameter M = 8,           // Number of fractional bits
    parameter MAX_ITER = 10    // Maximum allowed iterations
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

    // Implementation of the FSM with enhanced debugging
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            x_next <= 0;
            ready <= 0;
            iter_count <= 0;
            $display("Time: %0t, State: IDLE, Reset applied", $time);
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        x_next <= x;  // Latch initial x value
                        state <= CALC;
                        iter_count <= 0;
                        ready <= 0;
                        $display("Time: %0t, State: CALC, Start signal received", $time);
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
                        $display("Time: %0t, State: DONE, MAX_ITER reached", $time);
                    end

                    // Debugging: Monitor iteration count and x_next
                    $display("Time: %0t, State: CALC, iter_count: %d, x_next: %d, update_term: %d", $time, iter_count, x_next, update_term);
                end

                DONE: begin
                    ready <= 1;
                    $display("Time: %0t, State: DONE, Computation complete, x_next: %d", $time, x_next);
                    // Transition back to IDLE after ready is acknowledged
                    if (!start) begin
                        ready <= 0;
                        state <= IDLE;
                        $display("Time: %0t, State: IDLE, Ready acknowledged, transitioning to IDLE", $time);
                    end
                end
            endcase
        end
    end
endmodule