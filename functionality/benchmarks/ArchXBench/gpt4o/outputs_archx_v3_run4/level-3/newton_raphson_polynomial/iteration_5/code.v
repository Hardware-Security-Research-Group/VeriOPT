`timescale 1ns/1ns

module fixed_point_div#(parameter WIDTH = 16, parameter FRAC_BITS = 8)(
    input signed [WIDTH-1:0] numerator,
    input signed [WIDTH-1:0] denominator,
    output reg signed [WIDTH-1:0] result
);
    always @(*) begin
        // Ensure denominator is not zero to avoid division by zero
        if (denominator != 0) begin
            // FIX: Adjusted division with appropriate scaling for fixed-point precision
            result = (numerator << (FRAC_BITS + 8)) / denominator;
        end else begin
            result = 0; // Handle division by zero case
        end
    end
endmodule

module newton_raphson_poly_fixedpoint#(
    parameter WIDTH = 16,
    parameter FRAC = 8, // Parameter for fractional bits
    parameter MAX_ITER = 100 // Maximum iterations for convergence
)(
    input clk,
    input rst,
    input start,
    input signed [WIDTH-1:0] x_init,
    input signed [WIDTH-1:0] coeff0,
    input signed [WIDTH-1:0] coeff1,
    input signed [WIDTH-1:0] coeff2,
    input signed [WIDTH-1:0] coeff3,
    output reg signed [WIDTH-1:0] root,
    output reg ready,
    output reg valid
);

    // Internal Parameters
    typedef enum reg [1:0] {IDLE, CALC, VERIFY, DONE} state_t;
    reg [1:0] state;

    // Registers for current computation
    reg signed [WIDTH-1:0] x_current;
    reg signed [WIDTH*2-1:0] p_value; // FIX: Use wider bit-width for intermediate results
    reg signed [WIDTH*2-1:0] p_prime_value; // FIX: Wider bit-width for derivative
    wire signed [WIDTH-1:0] inv_p_prime;
    reg [6:0] iteration_count; // Sufficient bits for MAX_ITER

    // Instantiate fixed-point division module for reciprocal calculation
    fixed_point_div #(.WIDTH(WIDTH), .FRAC_BITS(FRAC)) div_inst (
        .numerator({WIDTH{1'b1}}), // Numerator = 1 in fixed-point
        .denominator(p_prime_value[WIDTH-1:0]), // Use lower bits for division
        .result(inv_p_prime)
    );

    // FSM and computation logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset Logic
            state <= IDLE;
            ready <= 0;
            valid <= 0;
            root <= 0;
            x_current <= 0;
            iteration_count <= 0;
        end else begin
            case(state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        x_current <= x_init;
                        iteration_count <= 0;
                        ready <= 0;
                        valid <= 0;
                        state <= CALC;
                    end
                end

                CALC: begin
                    // Polynomial Evaluation using Horner's method with wider precision
                    p_value = coeff3;
                    p_value = (p_value * x_current) >> FRAC;
                    p_value = ((p_value + coeff2) * x_current) >> FRAC;
                    p_value = ((p_value + coeff1) * x_current) >> FRAC;
                    p_value = p_value + coeff0;

                    // Derivative Evaluation with wider precision
                    p_prime_value = (coeff3 * 3 * x_current) >> FRAC;
                    p_prime_value = ((p_prime_value + (coeff2 << 1)) * x_current) >> FRAC;
                    p_prime_value = p_prime_value + coeff1;

                    // Newton-Raphson Update with wider precision
                    if (p_prime_value[WIDTH-1:0] != 0) begin // Check to prevent division by zero
                        x_current = x_current - ((p_value[WIDTH-1:0] * inv_p_prime) >> FRAC);
                    end

                    // Check for convergence or iteration limit
                    if (iteration_count >= MAX_ITER || p_value[WIDTH-1:0] < (1 << FRAC)) begin
                        state <= VERIFY;
                    end else begin
                        iteration_count <= iteration_count + 1;
                    end
                end

                VERIFY: begin
                    // Verify |p(x)| < tolerance
                    if (p_value[WIDTH-1:0] < (1 << FRAC)) begin
                        valid <= 1;
                    end else begin
                        valid <= 0;
                    end
                    root <= x_current;
                    ready <= 1;
                    state <= DONE;
                end

                DONE: begin
                    // Wait for reset
                    if (!start) begin
                        state <= IDLE;
                    end
                end
            endcase
        end
    end
endmodule