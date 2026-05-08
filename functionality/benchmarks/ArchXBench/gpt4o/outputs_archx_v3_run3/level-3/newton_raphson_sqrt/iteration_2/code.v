// Define the main module for square root calculation using Newton-Raphson in fixed-point arithmetic
module sqrt_newton_raphson_fixedpoint #(parameter n = 32, parameter m = 16, parameter MAX_ITER = 20) (
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

    // Define state parameters for the FSM
    localparam IDLE = 2'b00, INIT = 2'b01, CALC = 2'b10, DONE = 2'b11;

    // Declare necessary registers and wires
    reg [n-1:0] y, X_reg;
    reg [4:0] iteration; // Assume we need at most 20 iterations, hence 5 bits are sufficient
    reg [1:0] state;
    reg [n+m-1:0] numerator;
    wire [n-1:0] div_result;
    reg [n-1:0] y_next;

    // Instantiate division helper module
    fixed_point_divider #(n) divider (
        .numerator(numerator),
        .denominator(y),
        .result(div_result)
    );

    // State transition and main FSM logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic: Initialize all registers
            state <= IDLE;
            y <= 0;
            X_reg <= 0;
            iteration <= 0;
            ready <= 0;
            sqrt_result <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // IDLE state: Wait for start signal to latch input and move to INIT
                    ready <= 0;
                    if (start) begin
                        X_reg <= X;
                        state <= INIT;
                    end
                end
                INIT: begin
                    // INIT state: Initialize y and iteration counter, then move to CALC
                    y <= {1'b1, {(n-1){1'b0}}}; // Initial guess y = 1.0 (Qn.m)
                    iteration <= 0;
                    state <= CALC;
                end
                CALC: begin
                    // CALC state: Perform iteration
                    numerator <= X_reg << m; // Scale X for division
                    y_next <= (y + div_result) >> 1; // Calculate next y
                    iteration <= iteration + 1;
                    
                    // Check for convergence or max iterations
                    if (iteration >= MAX_ITER || y_next == y) begin
                        state <= DONE;
                    end else begin
                        y <= y_next;
                    end
                end
                DONE: begin
                    // DONE state: Output result and assert ready
                    sqrt_result <= y;
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

endmodule

// Define a helper module for fixed-point division
module fixed_point_divider #(parameter WIDTH = 32) (
    input [WIDTH*2-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output [WIDTH-1:0] result
);
    // Implement simple unsigned division
    assign result = numerator / denominator;
endmodule