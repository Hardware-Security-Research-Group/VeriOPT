`timescale 1ns/1ns

// Define a module for fixed-point multiplication
module fixed_point_mult #(parameter n = 16, parameter m = 8)(
    input [n-1:0] a,
    input [n-1:0] b,
    output [n-1:0] result
);
    // Result is scaled down by m to adjust for fixed-point multiplication
    assign result = (a * b) >> m;
endmodule

// Define a module for fixed-point division
module fixed_point_div #(parameter n = 16, parameter m = 8)(
    input [n-1:0] numerator,
    input [n-1:0] denominator,
    output [n-1:0] result
);
    // Result is scaled up by m before division to adjust for fixed-point division
    assign result = (numerator << m) / denominator;
endmodule

// Main module for Newton-Raphson polynomial root finding
module newton_raphson_poly_fixedpoint #(parameter n = 16, parameter m = 8, parameter MAX_ITER = 100)(
    input clk,
    input rst,
    input start,
    input [n-1:0] x_init,
    input [n-1:0] coeff0,
    input [n-1:0] coeff1,
    input [n-1:0] coeff2,
    input [n-1:0] coeff3,
    output reg [n-1:0] root,
    output reg ready,
    output reg valid
);

    // Define FSM states
    localparam IDLE = 2'b00, CALC = 2'b01, VERIFY = 2'b10, DONE = 2'b11;
    reg [1:0] state;

    // Registers and wires for calculations
    reg [n-1:0] x_current;
    reg [n-1:0] p_value;
    reg [n-1:0] p_prime_value;
    wire [n-1:0] inv_p_prime;
    wire [n-1:0] next_x;
    reg [7:0] iteration_count; // Assuming MAX_ITER < 256

    // Instantiate helper modules for fixed-point operations
    fixed_point_mult #(n, m) mult_p_prime(.a(p_value), .b(inv_p_prime), .result(next_x));
    fixed_point_div #(n, m) div_p_prime(.numerator(1 << m), .denominator(p_prime_value), .result(inv_p_prime));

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
                    // Evaluate p(x) using Horner's method
                    p_value <= coeff0 + (coeff1 * x_current >> m) + 
                               ((coeff2 * (x_current * x_current >> m)) >> m) + 
                               ((coeff3 * ((x_current * x_current >> m) * x_current >> m)) >> m);

                    // Evaluate p'(x)
                    p_prime_value <= coeff1 + 
                                     (2 * coeff2 * x_current >> m) + 
                                     ((3 * coeff3 * (x_current * x_current >> m)) >> m);

                    // Update x_current using Newton-Raphson iteration
                    x_current <= x_current - next_x;
                    iteration_count <= iteration_count + 1;

                    // Check for convergence or max iterations
                    if (iteration_count >= MAX_ITER || p_value < (1 << (m-2))) begin
                        state <= VERIFY;
                    end
                end

                VERIFY: begin
                    // Verify if |p(x)| is within tolerance
                    if (p_value < (1 << (m-2))) begin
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