module gradient_descent_poly #(
    parameter n = 16, // Bit-width of fixed-point representation
    parameter m = 8,  // Number of fractional bits
    parameter MAX_ITER = 100 // Maximum number of iterations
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

    // FSM states
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Registers for computation
    reg signed [n-1:0] x_current;
    reg signed [n-1:0] f_prime;
    reg [7:0] iteration_count; // Assuming 8 bits to count iterations, modify as needed

    // Intermediate wire for multiplication
    wire signed [2*n-1:0] product;

    // Step 2: FSM State Transitions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 5: Reset Logic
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
                    // Step 3: Derivative Calculation
                    f_prime <= ((a <<< 1) * x_current >>> m) + b;

                    // Step 4: Gradient Descent Update
                    // Calculate product and update x_current
                    x_current <= x_current - (product >>> m);

                    // Increment iteration count
                    iteration_count <= iteration_count + 1;

                    // Check for maximum iterations
                    if (iteration_count >= MAX_ITER) begin
                        state <= DONE;
                        x_next <= x_current;
                    end
                end

                DONE: begin
                    // Assert ready signal
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

    // Compute the product of alpha and f_prime
    assign product = alpha * f_prime;

endmodule