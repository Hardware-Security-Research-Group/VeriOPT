`timescale 1ns/1ps

module sqrt_newton_raphson_fixedpoint #(
    parameter n = 16, // Total bit width for input/output
    parameter m = 8,  // Number of fractional bits
    parameter max_iterations = 20 // Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

    // FSM State Definitions
    localparam IDLE = 2'd0;
    localparam CALC = 2'd1;
    localparam DONE = 2'd2;

    // Internal Registers and Wires
    reg [1:0] state; // FSM state register
    reg [n-1:0] y; // Current approximation of the square root
    reg [n-1:0] X_reg; // Latch input value
    reg [4:0] iteration_count; // Count iterations
    wire [n+m-1:0] div_result; // Result of division X/y
    wire [n+m-1:0] y_temp; // Temporary wire for scaled y
    wire [n+m-1:0] scaled_X; // Scaled version of X for division

    // Calculate scaled_X for division
    assign scaled_X = X_reg << m; // Shift left to maintain precision

    // Helper module for division
    div_fixedpoint #(
        .WIDTH(n+m)
    ) division (
        .numerator(scaled_X),
        .denominator(y),
        .result(div_result)
    );

    // FSM Implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset Logic
            state <= IDLE;
            ready <= 0;
            y <= 0;
            sqrt_result <= 0;
            iteration_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        X_reg <= X;
                        y <= (1 << m); // Initial guess is 1.0 in fixed-point
                        iteration_count <= 0;
                        state <= CALC;
                    end
                    ready <= 0;
                end

                CALC: begin
                    // Perform Newton-Raphson Iteration
                    y_temp = (y + div_result) >> 1; // y_next calculation
                    y <= y_temp[n-1:0]; // Update y with the lower bits
                    iteration_count <= iteration_count + 1;

                    // Check for convergence or max iterations
                    if (iteration_count >= max_iterations) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Output the result
                    sqrt_result <= y;
                    ready <= 1;
                    // Stay in DONE until reset
                end
            endcase
        end
    end

endmodule

// Division module for fixed-point arithmetic
module div_fixedpoint #(parameter WIDTH = 24) (
    input [WIDTH-1:0] numerator,
    input [WIDTH-1:0] denominator,
    output [WIDTH-1:0] result
);
    // Implement division logic (for simplicity, assuming non-zero denominator)
    assign result = numerator / denominator; // Simple division
endmodule