`timescale 1ns/1ns

// Define a module for fixed-point multiplication
module fixed_point_mult #(parameter WIDTH = 32, parameter FRAC = 16)(
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] result
);
    // Result is scaled down by FRAC to adjust for fixed-point multiplication
    assign result = (a * b) >> FRAC;
endmodule

// Define a module for fixed-point division
module fixed_point_div #(parameter WIDTH = 32, parameter FRAC = 16)(
    input [WIDTH-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output [WIDTH-1:0] result
);
    // Result is scaled up by FRAC before division to adjust for fixed-point division
    assign result = (denominator != 0) ? (numerator << FRAC) / denominator : 0;
endmodule

// Main module for Newton-Raphson polynomial root finding
module newton_raphson_poly_fixedpoint #(parameter WIDTH = 32, parameter FRAC = 16, parameter MAX_ITER = 100)(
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

    // Define FSM states
    localparam IDLE = 2'b00, CALC = 2'b01, VERIFY = 2'b10, DONE = 2'b11;
    reg [1:0] state;

    // Registers and wires for calculations
    reg [WIDTH-1:0] x_current;
    reg [WIDTH*2-1:0] p_value; // Use extended precision
    reg [WIDTH*2-1:0] p_prime_value; // Use extended precision
    wire [WIDTH-1:0] inv_p_prime;
    wire [WIDTH-1:0] next_x;
    reg [7:0] iteration_count; // Assuming MAX_ITER < 256

    // Instantiate helper modules for fixed-point operations
    fixed_point_mult #(WIDTH, FRAC) mult_p_prime(.a(p_value[WIDTH-1:0]), .b(inv_p_prime), .result(next_x));
    fixed_point_div #(WIDTH, FRAC) div_p_prime(.numerator(1 << FRAC), .denominator(p_prime_value[WIDTH-1:0]), .result(inv_p_prime));

    // FSM and State Management
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            iteration_count <= 0;
            ready <= 0;
            valid <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        x_current <= x_init;
                        iteration_count <= 0;
                        state <= CALC;
                    end
                end

                CALC: begin
                    // Evaluate p(x) using Horner's method with extended precision
                    p_value <= (coeff0 << FRAC) + ((coeff1 * x_current) >> FRAC) + 
                               (((coeff2 * ((x_current * x_current) >> FRAC)) >> FRAC)) + 
                               (((coeff3 * (((x_current * x_current) >> FRAC) * x_current)) >> FRAC) >> FRAC);

                    // Evaluate p'(x) with extended precision
                    p_prime_value <= (coeff1 << FRAC) + 
                                     ((2 * coeff2 * x_current) >> FRAC) + 
                                     (((3 * coeff3 * (x_current * x_current)) >> FRAC) >> FRAC);

                    // Avoid division by zero
                    if (p_prime_value[WIDTH-1:0] != 0) begin
                        // Update x_current using Newton-Raphson iteration
                        x_current <= x_current - next_x;
                    end

                    iteration_count <= iteration_count + 1;

                    // Check for convergence or max iterations with extended precision
                    if (iteration_count >= MAX_ITER || ((p_value[WIDTH-1:0] < (1 << (FRAC-2))) && (p_value[WIDTH-1:0] >= -(1 << (FRAC-2))))) begin
                        state <= VERIFY;
                    end
                end

                VERIFY: begin
                    // Verify if |p(x)| is within tolerance
                    if ((p_value[WIDTH-1:0] < (1 << (FRAC-2))) && (p_value[WIDTH-1:0] >= -(1 << (FRAC-2)))) begin
                        valid <= 1;
                    end
                    state <= DONE;
                end

                DONE: begin
                    ready <= 1;
                    // Wait in DONE state until reset
                end
            endcase
        end
    end

    // Output the root when ready
    always @(posedge clk) begin
        if (state == DONE) begin
            root <= x_current;
        end
    end

endmodule