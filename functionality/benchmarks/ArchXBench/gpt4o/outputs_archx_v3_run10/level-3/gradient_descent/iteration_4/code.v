module gradient_descent_poly #(
    parameter N = 16, // Fixed-point bit-width
    parameter M = 8,  // Number of fractional bits
    parameter MAX_ITER = 10 // Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input signed [N-1:0] x,       // Input x
    input signed [N-1:0] alpha,   // Learning rate
    input signed [N-1:0] a,       // Coefficient a
    input signed [N-1:0] b,       // Coefficient b
    output reg signed [N-1:0] x_next, // Output x_next
    output reg ready
);

    // FSM states
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Registers for computation
    reg signed [N-1:0] x_current; // Current x value
    reg signed [N-1:0] f_prime;   // Derivative value
    reg [7:0] iteration_count;    // Iteration counter

    // Intermediate wire for multiplication
    wire signed [2*N-1:0] product; // Product of alpha and f_prime

    // FSM State Transitions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            x_current <= 0;
            iteration_count <= 0;
            f_prime <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for the start signal to latch the initial x
                    if (start) begin
                        x_current <= x;
                        state <= CALC;
                        iteration_count <= 0;
                        ready <= 0;
                    end
                end

                CALC: begin
                    // Ensure iteration_count increments properly
                    iteration_count <= iteration_count + 1;

                    // Derivative calculation
                    f_prime <= ((a <<< 1) * x_current >>> M) + b;

                    // Gradient descent update
                    x_current <= x_current - (product >>> M);

                    // Check for maximum iterations
                    if (iteration_count >= MAX_ITER) begin
                        state <= DONE;
                        x_next <= x_current;
                    end
                end

                DONE: begin
                    // Assert ready signal
                    ready <= 1;
                end
            endcase
        end
    end

    // Compute the product of alpha and f_prime
    assign product = alpha * f_prime;

    // Enhanced Debugging: Display state, iteration count, and key variables
    always @(posedge clk) begin
        $display("State: %b, Iteration Count: %d, x_current: %d, f_prime: %d, Product: %d", 
                 state, iteration_count, x_current, f_prime, product);
    end

endmodule