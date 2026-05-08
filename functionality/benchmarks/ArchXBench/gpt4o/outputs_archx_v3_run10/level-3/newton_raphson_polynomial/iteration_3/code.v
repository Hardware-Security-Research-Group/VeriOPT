`timescale 1ns/1ns

// Helper module for fixed-point division
module fixed_point_div #(parameter WIDTH = 16, parameter FRAC = 8) (
    input signed [WIDTH-1:0] numerator,
    input signed [WIDTH-1:0] denominator,
    output reg signed [WIDTH-1:0] quotient
);
    always @* begin
        // Perform division and scale the result
        // Fix: Check for zero denominator and apply a minimum threshold
        if (denominator != 0) begin
            quotient = (numerator << FRAC) / denominator;
        end else begin
            quotient = {WIDTH{1'b0}}; // Set to zero or some error handling value
        end
    end
endmodule

// Main module for Newton-Raphson Polynomial Root Finding
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 16, 
    parameter FRAC = 8,     // Fix: Correctly handle fixed-point arithmetic
    parameter MAX_ITER = 50 // Fix: Ensure iteration limit is respected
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

    // FSM state definitions
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        VERIFY = 2'b10,
        DONE = 2'b11
    } state_t;

    // Registers and wires for state machine and calculations
    reg [1:0] state, next_state;
    reg signed [WIDTH-1:0] x_current, x_next;
    reg signed [WIDTH-1:0] p_x, p_prime_x;
    wire signed [WIDTH-1:0] inv_p_prime; // Reciprocal of p'(x)
    reg [31:0] iter_count; // Iteration counter
    reg signed [WIDTH-1:0] tolerance = 16'sh0001; // Example tolerance value

    // Instantiate fixed-point division module
    fixed_point_div #(WIDTH, FRAC) div_inst (
        .numerator(1 << FRAC), // 1 in fixed-point format
        .denominator(p_prime_x),
        .quotient(inv_p_prime)
    );

    // FSM and control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            ready <= 0;
            valid <= 0;
            x_current <= 0;
            root <= 0;
            iter_count <= 0;
        end else begin
            // State transitions
            state <= next_state;
            if (state == CALC) begin
                // Update current approximation of root
                x_current <= x_next;
                // Increment iteration counter
                iter_count <= iter_count + 1;
            end
            if (state == DONE) begin
                // Output final root
                root <= x_current;
                ready <= 1; // Set ready flag
            end
        end
    end

    // Next state logic and polynomial evaluations
    always @* begin
        next_state = state;
        case (state)
            IDLE: begin
                if (start) begin
                    x_current = x_init; // Fix: Proper initialization
                    iter_count = 0;
                    ready = 0; // Clear ready flag
                    next_state = CALC;
                end
            end
            CALC: begin
                // Fix: Use intermediate variables for polynomial evaluation
                reg signed [WIDTH-1:0] term1, term2, term3;
                term1 = (coeff1 * x_current) >>> FRAC; // a1*x
                term2 = ((coeff2 * x_current) >>> FRAC) * x_current >>> FRAC; // a2*x^2
                term3 = (((coeff3 * x_current) >>> FRAC) * x_current >>> FRAC) * x_current >>> FRAC; // a3*x^3

                p_x = coeff0 + term1 + term2 + term3; // p(x)
                p_prime_x = coeff1 + ((coeff2 * x_current) >>> (FRAC - 1)) + (((coeff3 * x_current) >>> FRAC) * x_current >>> (FRAC - 1)); // p'(x)

                // Calculate next approximation
                x_next = x_current - ((p_x * inv_p_prime) >>> FRAC);

                // Fix: Check for convergence or max iteration
                if ((p_x < tolerance && p_x > -tolerance) || (iter_count >= MAX_ITER)) begin
                    next_state = VERIFY;
                end
            end
            VERIFY: begin
                // Verification step
                if (p_x < tolerance && p_x > -tolerance) begin
                    valid = 1;
                end else begin
                    valid = 0;
                end
                next_state = DONE;
            end
            DONE: begin
                if (!start) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

endmodule