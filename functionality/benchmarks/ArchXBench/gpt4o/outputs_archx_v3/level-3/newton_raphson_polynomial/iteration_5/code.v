module fixed_point_mul #(parameter n = 32, parameter m = 16)(
    input signed [n-1:0] a,
    input signed [n-1:0] b,
    output signed [n-1:0] result
);
    // Multiplies two fixed-point numbers and returns the scaled result
    wire signed [2*n-1:0] full_result;
    assign full_result = a * b;
    assign result = full_result[n+m-1:m]; // Scale down to maintain fixed-point precision
endmodule

module fixed_point_div #(parameter n = 32, parameter m = 16)(
    input signed [n-1:0] numerator,
    input signed [n-1:0] denominator,
    output signed [n-1:0] result
);
    // Divides two fixed-point numbers and returns the result
    wire signed [2*n-1:0] extended_numerator;
    assign extended_numerator = {numerator, {m{1'b0}}}; // Scale numerator up
    assign result = extended_numerator / denominator;
endmodule

module newton_raphson_poly_fixedpoint #(
    parameter n = 32,
    parameter m = 16
)(
    input clk,
    input rst,
    input start,
    input signed [n-1:0] x_init,
    input signed [n-1:0] coeff0,
    input signed [n-1:0] coeff1,
    input signed [n-1:0] coeff2,
    input signed [n-1:0] coeff3,
    output reg signed [n-1:0] root,
    output reg ready,
    output reg valid
);

    // State Machine Declaration
    typedef enum reg [1:0] {IDLE, CALC, VERIFY, DONE} state_t;
    state_t state;

    // Internal Registers for Current and Next Root Approximation
    reg signed [n-1:0] x_current, x_next;
    reg signed [n-1:0] p_value, p_prime_value;
    reg signed [n-1:0] inv_p_prime;

    // Iteration and Tolerance Setup
    reg [7:0] iter_count;
    parameter signed [n-1:0] tolerance = 32'd100; // Example tolerance value

    // Intermediate wires for multiplication results
    wire signed [n-1:0] mul1, mul2, mul3, mul4, term4, term5;

    // Continuous assignments for polynomial terms
    assign mul1 = fixed_point_mul #(n, m)(.a(coeff1), .b(x_current));
    assign mul2 = fixed_point_mul #(n, m)(.a(coeff2), .b(x_current));
    assign mul3 = fixed_point_mul #(n, m)(.a(mul2), .b(x_current));
    assign mul4 = fixed_point_mul #(n, m)(.a(coeff3), .b(mul3));
    assign p_value = coeff0 + mul1 + mul4;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            ready <= 0;
            valid <= 0;
            root <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        x_current <= x_init;
                        iter_count <= 0;
                        ready <= 0;
                        valid <= 0;
                        state <= CALC;
                    end
                end

                CALC: begin
                    // Derivative Evaluation: p'(x) = coeff1 + 2*coeff2*x + 3*coeff3*x^2
                    assign term4 = fixed_point_mul #(n, m)(.a(coeff2 << 1), .b(x_current));
                    assign term5 = fixed_point_mul #(n, m)(.a(coeff3 * 3), .b(mul3));
                    p_prime_value <= coeff1 + term4 + term5;

                    // Compute inv_p_prime using fixed-point division
                    fixed_point_div #(n, m) div_inst (
                        .numerator(32'd1 << m), 
                        .denominator(p_prime_value), 
                        .result(inv_p_prime)
                    );

                    // Newton-Raphson Iterative Update: x_next = x_current - (p_value * inv_p_prime)
                    wire signed [n-1:0] update_term;
                    assign update_term = fixed_point_mul #(n, m)(.a(p_value), .b(inv_p_prime));
                    x_next <= x_current - update_term;

                    iter_count <= iter_count + 1;

                    // Check Convergence: |p_value| < tolerance
                    if (p_value < tolerance) begin
                        state <= VERIFY;
                    end else if (iter_count == 8'd255) begin // Max iteration count
                        state <= DONE;
                    end else begin
                        x_current <= x_next;
                    end
                end

                VERIFY: begin
                    if (p_value < tolerance) begin
                        valid <= 1;
                    end
                    state <= DONE;
                end

                DONE: begin
                    root <= x_next;
                    ready <= 1;
                end
            endcase
        end
    end
endmodule