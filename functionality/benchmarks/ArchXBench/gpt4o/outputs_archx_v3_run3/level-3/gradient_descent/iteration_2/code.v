module gradient_descent_poly #(
    parameter n = 16,  // Bit-width of fixed-point numbers
    parameter m = 8,   // Number of fractional bits
    parameter MAX_ITER = 100  // Maximum number of iterations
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

    // State Machine Declarations
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;

    // Registers for storing intermediate values
    reg signed [n-1:0] x_reg;
    reg signed [n+m-1:0] f_prime;  // Extended bit-width for precision
    reg signed [n+m-1:0] update;   // Extended bit-width for precision
    reg [7:0] iteration;           // Counter for iterations

    // Step 3: Initialize Registers and FSM
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            x_reg <= 0;
            iteration <= 0;
            ready <= 0;
        end else begin
            case (state)
                // Step 4: Latch Inputs on Start
                IDLE: begin
                    if (start) begin
                        x_reg <= x;
                        iteration <= 0;
                        state <= CALC;
                    end
                end

                // Step 5: Calculate Derivative f'(x)
                CALC: begin
                    f_prime <= ((2 * a * x_reg) >>> m) + b;  // Fixed-point derivative calculation

                    // Step 6: Compute Update Value
                    update <= (alpha * f_prime) >>> m;  // Fixed-point update calculation

                    // Step 7: Update x Value
                    x_reg <= x_reg - update;
                    iteration <= iteration + 1;

                    // Step 8: Check Convergence or Maximum Iterations
                    if (update == 0 || iteration >= MAX_ITER) begin
                        state <= DONE;
                    end
                end

                // Step 9: Output Result and Assert Ready
                DONE: begin
                    x_next <= x_reg;
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

endmodule