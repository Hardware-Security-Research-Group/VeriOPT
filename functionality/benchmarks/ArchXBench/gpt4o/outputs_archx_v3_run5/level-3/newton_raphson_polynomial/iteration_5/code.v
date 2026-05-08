// Newton-Raphson Polynomial Root Finding with Verification using Fixed-Point Arithmetic
`timescale 1ns/1ps

module fixed_point_div #(parameter WIDTH = 16, parameter FRAC = 8)
(
    input [WIDTH-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output reg [WIDTH-1:0] result
);
    always @(*) begin
        // Extended precision division with check for zero denominator
        if (denominator != 0) begin
            result = (numerator << FRAC) / denominator; // Correct fixed-point division
        end else begin
            result = 0; // Handle division by zero
        end
    end
endmodule

module newton_raphson_poly_fixedpoint #(parameter WIDTH = 16, parameter FRAC = 8, parameter MAX_ITER = 100)
(
    input clk,
    input rst,
    input start,
    input [WIDTH-1:0] x_init,
    input [WIDTH-1:0] coeff0,
    input [WIDTH-1:0] coeff1,
    input [WIDTH-1:0] coeff2,
    input [WIDTH-1:0] coeff3,
    output reg [WIDTH-1:0] root,
    output reg ready,
    output reg valid
);

    // FSM states
    typedef enum reg [1:0] {IDLE, CALC, VERIFY, DONE} state_t;
    reg [1:0] state;

    // Registers
    reg [WIDTH-1:0] x_curr, x_next;
    reg [WIDTH-1:0] p_val, p_prime_val;
    reg [7:0] iteration_count; // Counter for iterations
    wire [WIDTH-1:0] inv_p_prime;

    // Extended precision wires for calculations
    reg signed [WIDTH+FRAC-1:0] extended_p_val;
    reg signed [WIDTH+FRAC-1:0] extended_result;

    // Instantiation of fixed-point division module
    fixed_point_div #(WIDTH, FRAC) div_inst (
        .numerator({1'b1, {WIDTH-1{1'b0}}}), // 1 in fixed-point representation
        .denominator(p_prime_val),
        .result(inv_p_prime)
    );

    // Polynomial evaluation using Horner's method
    function [WIDTH-1:0] eval_poly;
        input [WIDTH-1:0] x;
        reg signed [WIDTH+FRAC-1:0] temp;
        begin
            temp = (coeff3 * x) >>> FRAC; // Scale by FRAC
            temp = (temp + coeff2) * x >>> FRAC; // Horner's method
            temp = (temp + coeff1) * x >>> FRAC;
            eval_poly = temp + coeff0;
        end
    endfunction

    // Derivative evaluation
    function [WIDTH-1:0] eval_poly_prime;
        input [WIDTH-1:0] x;
        reg signed [WIDTH+FRAC-1:0] temp;
        begin
            temp = (3 * coeff3 * x) >>> FRAC; // Scale coefficients
            temp = (temp + 2 * coeff2) * x >>> FRAC;
            eval_poly_prime = temp + coeff1;
        end
    endfunction

    // State machine and logic implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic for FSM and registers
            state <= IDLE;
            x_curr <= 0;
            iteration_count <= 0;
            ready <= 0;
            valid <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 1: Latch initial guess and initialize
                    if (start) begin
                        x_curr <= x_init; // Ensure initial guess is latched correctly
                        iteration_count <= 0;
                        state <= CALC;
                    end
                end

                CALC: begin
                    // Polynomial and derivative evaluations
                    p_val <= eval_poly(x_curr);
                    p_prime_val <= eval_poly_prime(x_curr);

                    // Newton-Raphson update
                    if (p_prime_val != 0) begin // Check for zero derivative
                        extended_p_val = p_val; // Use extended precision for calculation
                        extended_result = (extended_p_val * inv_p_prime) >>> FRAC;
                        x_next <= x_curr - extended_result[WIDTH-1:0]; // Correct fixed-point calculation
                    end else begin
                        x_next <= x_curr; // If derivative is zero, do not update
                    end

                    // Check for convergence or max iterations
                    if (iteration_count >= MAX_ITER || (x_curr == x_next)) begin // Add convergence check
                        state <= VERIFY;
                    end else begin
                        x_curr <= x_next; // Update current x value
                        iteration_count <= iteration_count + 1;
                    end
                end

                VERIFY: begin
                    // Step 7: Verification block
                    if (p_val < (1 << (FRAC-1))) begin // Tolerance check
                        valid <= 1;
                    end else begin
                        valid <= 0;
                    end
                    state <= DONE;
                end

                DONE: begin
                    // Step 8: Output and ready signal
                    root <= x_next;
                    ready <= 1;
                    // Remain in DONE until reset
                end
            endcase
        end
    end

endmodule