// Corrected module for Newton-Raphson Polynomial Root Finding
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 16,  // Bit-width of fixed-point representation
    parameter FRAC = 8,    // Number of fractional bits
    parameter MAX_ITER = 50  // Maximum iterations for convergence
)(
    input clk,                      // Clock signal
    input rst,                      // Reset signal
    input start,                    // Start signal to initiate computation
    input [WIDTH-1:0] x_init,       // Initial guess for the root
    input [WIDTH-1:0] coeff0,       // Polynomial coefficient a0
    input [WIDTH-1:0] coeff1,       // Polynomial coefficient a1
    input [WIDTH-1:0] coeff2,       // Polynomial coefficient a2
    input [WIDTH-1:0] coeff3,       // Polynomial coefficient a3
    output reg [WIDTH-1:0] root,    // Computed root
    output reg ready,               // Ready signal indicating completion
    output reg valid                // Valid signal indicating successful verification
);

    // Define states for the FSM with unique 3-bit values
    typedef enum reg [2:0] {
        IDLE = 3'b000,
        INIT = 3'b001,
        CALC = 3'b010,
        VERIFY = 3'b011,
        DONE = 3'b100  // Adjusted to a unique 3-bit value
    } state_type;

    // Registers and wires
    reg [WIDTH-1:0] x_current;  // Current estimate of the root
    reg [WIDTH-1:0] p_value;    // Polynomial value at x_current
    reg [WIDTH-1:0] p_prime_value;  // Derivative value at x_current
    reg [WIDTH-1:0] inv_p_prime;    // Inverse of the derivative
    reg [5:0] iteration_count;      // Count of iterations
    state_type state;               // Current state of the FSM

    // Function for fixed-point multiplication
    function [WIDTH-1:0] fixed_point_mul;
        input [WIDTH-1:0] a, b;
        reg [2*WIDTH-1:0] product;  // Extended width for intermediate result
        begin
            product = a * b;
            fixed_point_mul = product[WIDTH+FRAC-1:FRAC];  // Scale down the result
        end
    endfunction

    // Function for fixed-point division
    function [WIDTH-1:0] fixed_point_div;
        input [WIDTH-1:0] numerator, denominator;
        reg [2*WIDTH-1:0] dividend;  // Extended width for intermediate result
        begin
            dividend = {numerator, {FRAC{1'b0}}};  // Scale up the numerator
            fixed_point_div = dividend / denominator;
        end
    endfunction

    // FSM and logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset state
            state <= IDLE;
            x_current <= 0;
            root <= 0;
            ready <= 0;
            valid <= 0;
            iteration_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        x_current <= x_init;
                        state <= INIT;
                    end
                end

                INIT: begin
                    // Evaluate polynomial and derivative
                    p_value <= coeff0 + fixed_point_mul(coeff1, x_current) +
                               fixed_point_mul(coeff2, fixed_point_mul(x_current, x_current)) +
                               fixed_point_mul(coeff3, fixed_point_mul(x_current, fixed_point_mul(x_current, x_current)));
                    
                    p_prime_value <= coeff1 + fixed_point_mul(2*coeff2, x_current) +
                                     fixed_point_mul(3*coeff3, fixed_point_mul(x_current, x_current));
                    
                    state <= CALC;
                end

                CALC: begin
                    // Newton-Raphson iteration
                    inv_p_prime <= fixed_point_div(1 << FRAC, p_prime_value);  // Reciprocal of derivative
                    x_current <= x_current - fixed_point_mul(p_value, inv_p_prime);
                    iteration_count <= iteration_count + 1;

                    // Check convergence or maximum iterations
                    if (iteration_count >= MAX_ITER || (p_value[WIDTH-1:0] < (1 << (FRAC-4)))) begin
                        state <= VERIFY;
                    end
                end

                VERIFY: begin
                    // Verification of the root
                    if (p_value[WIDTH-1:0] < (1 << (FRAC-4))) begin  // Within tolerance
                        valid <= 1;
                    end else begin
                        valid <= 0;
                    end
                    root <= x_current;
                    ready <= 1;
                    state <= DONE;
                end

                DONE: begin
                    // Hold state until reset
                end

            endcase
        end
    end

endmodule