module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 32, // Default bit-width for fixed-point
    parameter FRAC = 16,  // Default number of fractional bits
    parameter MAX_ITER = 100 // Default maximum number of iterations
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

// Internal Registers and Wires
reg [WIDTH-1:0] x_current, x_next;
reg [WIDTH-1:0] p_x, p_prime_x;
reg [3:0] state; // FSM State
reg [7:0] iteration_count;
reg [WIDTH-1:0] inv_p_prime; // Changed from wire to reg to allow assignment within always block

// Debugging Signals
reg [WIDTH-1:0] debug_p_x, debug_p_prime_x, debug_x_next;

// Fixed-Point Arithmetic Functions
function [WIDTH-1:0] fixed_point_mul;
    input [WIDTH-1:0] a, b;
    reg [2*WIDTH-1:0] product; // Use extended width for intermediate multiplication
    begin
        product = a * b;
        fixed_point_mul = product[WIDTH-1+FRAC:FRAC]; // Correct scaling by selecting the proper range
    end
endfunction

function [WIDTH-1:0] fixed_point_div;
    input [WIDTH-1:0] a, b;
    reg [2*WIDTH-1:0] dividend; // Use extended width for intermediate division
    begin
        // Handle division by zero case
        if (b == 0) 
            fixed_point_div = {WIDTH{1'b1}}; // Return max value to indicate error
        else begin
            dividend = a << FRAC;
            fixed_point_div = dividend / b; // Scale and divide
        end
    end
endfunction

// FSM for Newton-Raphson Iteration
parameter IDLE = 0, CALC = 1, VERIFY = 2, DONE = 3;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all state and registers
        state <= IDLE;
        ready <= 0;
        valid <= 0;
        root <= 0;
        x_current <= 0;
        iteration_count <= 0;
    end else begin
        case (state)
            IDLE: begin
                if (start) begin
                    // Latch initial guess and start computation
                    x_current <= x_init;
                    iteration_count <= 0;
                    state <= CALC;
                end
            end
            CALC: begin
                // Evaluate polynomial p(x) using Horner's method
                p_x <= coeff0 + fixed_point_mul(x_current, (coeff1 + fixed_point_mul(x_current, (coeff2 + fixed_point_mul(x_current, coeff3)))));
                // Evaluate derivative p'(x)
                p_prime_x <= coeff1 + fixed_point_mul(x_current, (2 * coeff2 + fixed_point_mul(x_current, 3 * coeff3)));
                // Calculate inverse of p' using fixed-point division
                inv_p_prime <= fixed_point_div(1 << FRAC, p_prime_x);
                // Newton-Raphson update
                x_next <= x_current - fixed_point_mul(p_x, inv_p_prime);
                // Debugging assignments
                debug_p_x <= p_x;
                debug_p_prime_x <= p_prime_x;
                debug_x_next <= x_next;
                // Check for convergence
                if (iteration_count >= MAX_ITER || (x_next == x_current)) begin
                    state <= VERIFY;
                end else begin
                    x_current <= x_next;
                    iteration_count <= iteration_count + 1;
                end
            end
            VERIFY: begin
                // Verify if the computed root meets the tolerance
                if (p_x < (1 << FRAC))
                    valid <= 1;
                else
                    valid <= 0;
                state <= DONE;
            end
            DONE: begin
                // Output the result
                ready <= 1;
                root <= x_next;
            end
        endcase
    end
end

endmodule