// Module to perform fixed-point division
module fixed_point_divider #(parameter WIDTH = 32, FRAC_BITS = 16) (
    input [WIDTH-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output reg [WIDTH-1:0] quotient
);
    always @(*) begin
        // Perform division with extended precision to avoid overflow
        quotient = (numerator << FRAC_BITS) / denominator;
    end
endmodule

// Module to implement Newton-Raphson Polynomial Root Finding with Verification
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 32,
    parameter FRAC_BITS = 16, // Corrected parameter name
    parameter MAX_ITER = 100
) (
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

    // FSM States
    localparam IDLE = 2'd0, CALC = 2'd1, VERIFY = 2'd2, DONE = 2'd3;
    reg [1:0] state;

    // Registers for computation
    reg [WIDTH-1:0] x_current, x_next;
    reg [WIDTH-1:0] p_val, p_prime_val;
    reg [31:0] iteration_count;

    // Instantiate the fixed-point divider
    wire [WIDTH-1:0] inv_p_prime;
    fixed_point_divider #(WIDTH, FRAC_BITS) divider (
        .numerator({{(WIDTH-FRAC_BITS){1'b0}}, 1'b1, {FRAC_BITS-1{1'b0}}}), // 1 in fixed-point
        .denominator(p_prime_val),
        .quotient(inv_p_prime)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 3: Reset condition: Initialize FSM to IDLE state
            state <= IDLE;
            ready <= 1'b0;
            valid <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 3: Wait for start signal to initialize computation
                    ready <= 1'b0;
                    if (start) begin
                        x_current <= x_init;
                        iteration_count <= 0;
                        state <= CALC;
                    end
                end
                CALC: begin
                    // Step 4 & 5: Evaluate polynomial p(x) and p'(x) using Horner's method
                    p_val <= coeff0 + ((coeff1 + ((coeff2 + (coeff3 * x_current >> FRAC_BITS)) * x_current >> FRAC_BITS)) * x_current >> FRAC_BITS);
                    p_prime_val <= coeff1 + ((2 * coeff2 + (3 * coeff3 * x_current >> FRAC_BITS)) * x_current >> FRAC_BITS);

                    // Step 5: Compute x_next using Newton-Raphson method
                    x_next <= x_current - (p_val * inv_p_prime >> FRAC_BITS);

                    // Step 6: Convergence check
                    if (|p_val < (1 << (FRAC_BITS - 4)) || iteration_count >= MAX_ITER) begin
                        state <= VERIFY;
                    end else begin
                        x_current <= x_next;
                        iteration_count <= iteration_count + 1;
                    end
                end
                VERIFY: begin
                    // Step 8: Verify if the root meets user-defined criteria
                    if (|p_val < (1 << (FRAC_BITS - 4))) begin
                        valid <= 1'b1;
                    end else begin
                        valid <= 1'b0;
                    end
                    state <= DONE;
                end
                DONE: begin
                    // Step 9: Set output root and ready signal
                    root <= x_current;
                    ready <= 1'b1;
                    // Stay in DONE until reset
                end
            endcase
        end
    end
endmodule