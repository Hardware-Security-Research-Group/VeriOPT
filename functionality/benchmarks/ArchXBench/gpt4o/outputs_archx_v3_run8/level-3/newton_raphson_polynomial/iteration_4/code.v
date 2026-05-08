// Corrected module for Newton-Raphson Polynomial Root Finding
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 16,  // Bit-width of fixed-point representation
    parameter FRAC = 8,    // Number of fractional bits
    parameter MAX_ITER = 50  // Maximum iterations for convergence
)(
    input clk,                      // Clock signal
    input rst,                      // Reset signal
    input start,                    // Start signal to initiate computation
    input signed [WIDTH-1:0] x_init, // Initial guess for the root
    input signed [WIDTH-1:0] coeff0, // Polynomial coefficient a0
    input signed [WIDTH-1:0] coeff1, // Polynomial coefficient a1
    input signed [WIDTH-1:0] coeff2, // Polynomial coefficient a2
    input signed [WIDTH-1:0] coeff3, // Polynomial coefficient a3
    output reg signed [WIDTH-1:0] root, // Computed root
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
    reg signed [WIDTH-1:0] x_current;  // Current estimate of the root
    reg signed [WIDTH-1:0] p_value;    // Polynomial value at x_current
    reg signed [WIDTH-1:0] p_prime_value;  // Derivative value at x_current
    reg signed [WIDTH-1:0] inv_p_prime;    // Inverse of the derivative
    reg [5:0] iteration_count;      // Count of iterations
    state_type state;               // Current state of the FSM

    // Function for fixed-point multiplication
    function signed [WIDTH-1:0] fixed_point_mul;
        input signed [WIDTH-1:0] a, b;
        reg signed [2*WIDTH-1:0] product;  // Extended width for intermediate result
        begin
            product = a * b;
            fixed_point_mul = product[WIDTH+FRAC-1:FRAC];  // Scale down the result
        end
    endfunction

    // Function for fixed-point division
    function signed [WIDTH-1:0] fixed_point_div;
        input signed [WIDTH-1:0] numerator, denominator;
        reg signed [2*WIDTH-1:0] dividend;  // Extended width for intermediate result
        begin
            // Protect against division by zero
            if (denominator != 0) begin
                dividend = {numerator, {FRAC{1'b0}}};  // Scale up the numerator
                fixed_point_div = dividend / denominator;
            end else begin
                fixed_point_div = {WIDTH{1'b0}};  // Return zero if denominator is zero
            end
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
                    // Evaluate polynomial and derivative using Horner's method
                    p_value <= coeff0 + fixed_point_mul(coeff1, x_current) +
                               fixed_point_mul(coeff2, fixed_point_mul(x_current, x_current)) +
                               fixed_point_mul(coeff3, fixed_point_mul(x_current, fixed_point_mul(x_current, x_current)));
                    
                    p_prime_value <= coeff1 + fixed_point_mul({2{1'b0}} + coeff2, x_current) +
                                     fixed_point_mul({3{1'b0}} + coeff3, fixed_point_mul(x_current, x_current));
                    
                    state <= CALC;
                end

                CALC: begin
                    // Newton-Raphson iteration
                    inv_p_prime <= fixed_point_div(1 << FRAC, p_prime_value);  // Reciprocal of derivative
                    x_current <= x_current - fixed_point_mul(p_value, inv_p_prime);
                    iteration_count <= iteration_count + 1;

                    // Check convergence or maximum iterations
                    if (iteration_count >= MAX_ITER || (p_value[WIDTH-1:0] < (1 << (FRAC-3)))) begin
                        state <= VERIFY;
                    end
                end

                VERIFY: begin
                    // Verification of the root
                    if (p_value[WIDTH-1:0] < (1 << (FRAC-3))) begin  // Within tolerance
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