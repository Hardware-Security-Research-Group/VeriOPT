module gradient_descent_poly #(
    parameter N = 16,          // Bit-width of the signals
    parameter M = 8,           // Fractional bits in fixed-point representation
    parameter MAX_ITER = 100   // Maximum number of iterations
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

    // FSM state definitions
    parameter IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Internal registers and wires
    reg signed [N-1:0] current_x;           // Register to hold the current value of x
    reg signed [N-1:0] current_derivative;  // Register to hold the computed derivative
    reg [31:0] iteration_count;             // Counter for iterations
    reg signed [N+M-1:0] scaled_derivative; // Register to hold the scaled derivative
    reg signed [N-1:0] next_x;              // Register to hold the next value of x

    // Reset and initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_x <= 0;                 // Initialize current_x to 0
            iteration_count <= 0;           // Initialize iteration_count to 0
            state <= IDLE;                  // Set initial state to IDLE
            ready <= 0;                     // Set ready flag to 0
        end else begin
            case (state)
                IDLE: begin
                    // IDLE State: Wait for start signal to latch x
                    if (start) begin
                        current_x <= x;     // Latch initial x value
                        iteration_count <= 0; // Reset iteration count
                        state <= CALC;      // Transition to CALC state
                    end
                end

                CALC: begin
                    // CALC State: Perform gradient descent calculation
                    // Calculate the derivative f'(x) = ((2 * a * x) >>> M) + b
                    current_derivative <= ((2 * a * current_x) >>> M) + b;

                    // Calculate the scaled derivative and next x
                    scaled_derivative <= (alpha * current_derivative) >>> M;
                    next_x <= current_x - scaled_derivative;

                    // Update current x and increment iteration count
                    current_x <= next_x;
                    iteration_count <= iteration_count + 1;

                    // Debugging: Print iteration count and current x
                    $display("Iteration %d: current_x = %d", iteration_count, current_x);

                    // Check for convergence or max iteration
                    if (iteration_count >= MAX_ITER) begin
                        state <= DONE;      // Transition to DONE state
                    end
                end

                DONE: begin
                    // DONE State: Output final result and set ready flag
                    ready <= 1;
                    x_next <= current_x;    // Assign final value to x_next
                    // Debugging: Print final x value
                    $display("Final x_next = %d", current_x);
                end

            endcase
        end
    end

endmodule