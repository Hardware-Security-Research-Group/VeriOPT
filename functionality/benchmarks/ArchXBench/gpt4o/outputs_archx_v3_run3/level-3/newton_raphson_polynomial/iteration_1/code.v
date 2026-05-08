`timescale 1ns / 1ps

// Helper module for fixed-point division
module fixed_point_div #(parameter WIDTH = 32, FRAC_BITS = 16)(
    input [WIDTH-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output reg [WIDTH-1:0] quotient
);
    always @(*) begin
        quotient = (numerator << FRAC_BITS) / denominator; // Shift left for fixed-point division
    end
endmodule

// Main Newton-Raphson Polynomial Root Finding Module
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 32,
    parameter FRAC_BITS = 16, // Corrected parameter name to match testbench
    parameter MAX_ITER = 100,
    parameter TOLERANCE = 1 << (FRAC_BITS - 4) // Example tolerance
)(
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

    // FSM State Encoding
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        VERIFY = 2'b10,
        DONE = 2'b11
    } state_t;
    
    reg [1:0] state, next_state;

    // Registers and Wires
    reg [WIDTH-1:0] current_x, next_x;
    reg [WIDTH-1:0] p_val, p_prime_val;
    reg [WIDTH-1:0] inv_p_prime;
    reg [7:0] iterations;
    reg valid_flag;
    wire converged;

    // Instantiate fixed-point division module
    fixed_point_div #(WIDTH, FRAC_BITS) div_inst (
        .numerator(1 << FRAC_BITS), // Fixed-point representation of 1
        .denominator(p_prime_val),
        .quotient(inv_p_prime)
    );

    // Convergence Check
    assign converged = (p_val < TOLERANCE);

    // FSM State Transition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            iterations <= 0;
            ready <= 0;
            valid <= 0;
        end else begin
            state <= next_state;
        end
    end

    // FSM Next State Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start) begin
                    next_state = CALC;
                end else begin
                    next_state = IDLE;
                end
            end

            CALC: begin
                if (iterations < MAX_ITER && !converged) begin
                    next_state = CALC;
                end else begin
                    next_state = VERIFY;
                end
            end

            VERIFY: begin
                next_state = DONE;
            end

            DONE: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    // Polynomial Evaluation using Horner's Method
    always @(posedge clk) begin
        if (state == CALC) begin
            // Evaluate p(x)
            p_val <= coeff0 + 
                     (coeff1 * current_x >> FRAC_BITS) + 
                     (coeff2 * (current_x * current_x) >> (2*FRAC_BITS)) + 
                     (coeff3 * (current_x * current_x * current_x) >> (3*FRAC_BITS));
            
            // Evaluate p'(x)
            p_prime_val <= coeff1 + 
                           (2 * coeff2 * current_x >> FRAC_BITS) + 
                           (3 * coeff3 * (current_x * current_x) >> (2*FRAC_BITS));

            // Newton-Raphson Update
            next_x <= current_x - ((p_val * inv_p_prime) >> FRAC_BITS);

            // Update current_x and iteration count
            current_x <= next_x;
            iterations <= iterations + 1;
        end
    end

    // Verification Logic
    always @(posedge clk) begin
        if (state == VERIFY) begin
            valid_flag <= converged;
        end
    end

    // Output Logic
    always @(posedge clk) begin
        if (state == DONE) begin
            root <= current_x;
            ready <= 1;
            valid <= valid_flag;
        end else begin
            ready <= 0;
            valid <= 0;
        end
    end

endmodule