`timescale 1ns/1ns

// Module for the gradient descent algorithm
module gradient_descent_poly #(
    parameter N = 16, // Parameter N: Bit-width of the fixed-point numbers
    parameter M = 8,  // Parameter M: Number of fractional bits in the fixed-point representation
    parameter MAX_ITER = 10 // Parameter MAX_ITER: Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input signed [N-1:0] x,
    input signed [N-1:0] alpha,
    input signed [N-1:0] a,
    input signed [N-1:0] b,
    output reg signed [N-1:0] x_next,
    output reg ready
);

    // FSM States
    parameter IDLE = 2'b00;
    parameter CALC = 2'b01;
    parameter DONE = 2'b10;

    reg [1:0] state; // Current state of the FSM
    reg signed [N-1:0] x_reg; // Register to hold the current value of x
    reg [7:0] iteration_count; // Register to track the number of iterations

    // Wires for intermediate computations
    wire signed [(N+M)-1:0] f_prime;
    wire signed [(N+M)-1:0] alpha_f_prime;

    // Continuous assignment for f_prime
    assign f_prime = ((2 * a * x_reg) >>> M) + b;

    // Continuous assignment for alpha_f_prime
    assign alpha_f_prime = (alpha * f_prime) >>> M;

    // FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            x_reg <= 0;
            iteration_count <= 0;
            ready <= 0;
            // Debug: Reset condition
            $display("Reset: State set to IDLE");
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        x_reg <= x; // Latch the initial x value
                        state <= CALC; // Transition to CALC state
                        // Debug: State transition to CALC
                        $display("Transition to CALC state");
                    end
                end

                CALC: begin
                    // Update x_reg
                    x_reg <= x_reg - alpha_f_prime;
                    
                    // Increment iteration count
                    iteration_count <= iteration_count + 1;

                    // Debug: Display state, iteration count, and x_reg for monitoring
                    $display("State: CALC, Iteration: %d, x_reg: %h", iteration_count, x_reg);
                    
                    // Check for convergence
                    if (iteration_count >= MAX_ITER) begin // Use MAX_ITER parameter
                        state <= DONE; // Transition to DONE state
                        // Debug: State transition to DONE
                        $display("Transition to DONE state");
                    end
                end

                DONE: begin
                    // Output the final x value
                    x_next <= x_reg;
                    // Assert the ready signal
                    ready <= 1;
                    // Debug: State in DONE
                    $display("State: DONE, x_next: %h", x_next);
                    // Wait for reset to transition back to IDLE
                end
            endcase
        end
    end

endmodule