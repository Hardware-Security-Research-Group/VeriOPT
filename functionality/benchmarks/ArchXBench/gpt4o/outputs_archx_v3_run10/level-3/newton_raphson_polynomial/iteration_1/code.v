`timescale 1ns/1ns

// Helper module for fixed-point division
module fixed_point_div #(parameter WIDTH = 16, parameter FRAC = 8) (
    input [WIDTH-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output reg [WIDTH-1:0] quotient
);
    always @* begin
        // Perform division and scale the result
        quotient = (numerator << FRAC) / denominator;
    end
endmodule

// Main module for Newton-Raphson Polynomial Root Finding
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 16, 
    parameter FRAC = 8,     // Fix: Added FRAC parameter for fractional bits
    parameter MAX_ITER = 50 // Fix: Added MAX_ITER parameter for iteration limit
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

    // FSM state definitions
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        VERIFY = 2'b10,
        DONE = 2'b11
    } state_t;

    // Registers and wires for state machine and calculations
    reg [1:0] state, next_state;
    reg [WIDTH-1:0] x_current, x_next;
    reg [WIDTH-1:0] p_x, p_prime_x;
    wire [WIDTH-1:0] inv_p_prime; // Reciprocal of p'(x)
    reg [WIDTH-1:0] tolerance = 16'h0001; // Example tolerance value
    reg [31:0] iter_count; // Fix: Added iteration counter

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
            iter_count <= 0; // Fix: Initialize iteration counter on reset
        end else begin
            // State transitions
            state <= next_state;
            if (state == CALC) begin
                // Update current approximation of root
                x_current <= x_next;
                // Fix: Increment iteration count during CALC state
                iter_count <= iter_count + 1;
            end
            if (state == DONE) begin
                // Output final root
                root <= x_current;
            end
        end
    end

    // Next state logic
    always @* begin
        next_state = state;
        case (state)
            IDLE: begin
                if (start) begin
                    x_current = x_init;
                    iter_count = 0; // Fix: Reset iteration counter at start
                    next_state = CALC;
                end
            end
            CALC: begin
                // Perform Newton-Raphson iteration
                p_x = coeff0 + x_current * (coeff1 + x_current * (coeff2 + x_current * coeff3)); // Horner's method
                p_prime_x = coeff1 + x_current * (coeff2 << 1) + x_current * x_current * (coeff3 * 3); // Derivative
                x_next = x_current - (p_x * inv_p_prime);
                
                // Fix: Check for convergence or max iteration
                if ((p_x < tolerance || p_x > -tolerance) || (iter_count >= MAX_ITER)) begin
                    next_state = VERIFY;
                end
            end
            VERIFY: begin
                // Verification step
                if (p_x < tolerance || p_x > -tolerance) begin
                    valid = 1;
                end else begin
                    valid = 0;
                end
                next_state = DONE;
            end
            DONE: begin
                ready = 1;
                if (!start) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

endmodule