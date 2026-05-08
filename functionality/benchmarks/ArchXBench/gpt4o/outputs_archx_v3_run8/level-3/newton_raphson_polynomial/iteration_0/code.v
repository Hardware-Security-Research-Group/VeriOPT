// Define the module for Newton-Raphson Polynomial Root Finding
module newton_raphson_poly_fixedpoint #(
    parameter n = 16,  // Bit-width of fixed-point representation
    parameter m = 8    // Number of fractional bits
)(
    input clk,                      // Clock signal
    input rst,                      // Reset signal
    input start,                    // Start signal to initiate computation
    input [n-1:0] x_init,           // Initial guess for the root
    input [n-1:0] coeff0,           // Polynomial coefficient a0
    input [n-1:0] coeff1,           // Polynomial coefficient a1
    input [n-1:0] coeff2,           // Polynomial coefficient a2
    input [n-1:0] coeff3,           // Polynomial coefficient a3
    output reg [n-1:0] root,        // Computed root
    output reg ready,               // Ready signal indicating completion
    output reg valid                // Valid signal indicating successful verification
);

    // Define states for the FSM
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        INIT = 2'b01,
        CALC = 2'b10,
        VERIFY = 2'b11,
        DONE = 2'b100
    } state_type;

    // Registers and wires
    reg [n-1:0] x_current;
    reg [n-1:0] p_value;
    reg [n-1:0] p_prime_value;
    reg [n-1:0] inv_p_prime;
    reg [3:0] iteration_count;
    state_type state;

    // Function for fixed-point multiplication
    function [n-1:0] fixed_point_mul;
        input [n-1:0] a, b;
        reg [2*n-1:0] product;  // Extended width for intermediate result
        begin
            product = a * b;
            fixed_point_mul = product[n+m-1:m];  // Scale down the result
        end
    endfunction

    // Function for fixed-point division
    function [n-1:0] fixed_point_div;
        input [n-1:0] numerator, denominator;
        reg [2*n-1:0] dividend;  // Extended width for intermediate result
        begin
            dividend = {numerator, {m{1'b0}}};  // Scale up the numerator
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
                    inv_p_prime <= fixed_point_div(1 << m, p_prime_value);  // Reciprocal of derivative
                    x_current <= x_current - fixed_point_mul(p_value, inv_p_prime);
                    iteration_count <= iteration_count + 1;

                    // Check convergence or maximum iterations
                    if (iteration_count >= 10 || (p_value[n-1:0] < (1 << (m-4)))) begin
                        state <= VERIFY;
                    end
                end

                VERIFY: begin
                    // Verification of the root
                    if (p_value[n-1:0] < (1 << (m-4))) begin  // Within tolerance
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