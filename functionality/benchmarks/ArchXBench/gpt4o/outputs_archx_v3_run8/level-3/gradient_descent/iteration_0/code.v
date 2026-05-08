`timescale 1ns/1ns

// Parameters for fixed-point representation
parameter WIDTH = 16; // Bit-width of the fixed-point numbers
parameter FRACTIONAL_BITS = 8; // Number of fractional bits in the fixed-point representation

// Module for the gradient descent algorithm
module gradient_descent_poly(
    input clk,
    input rst,
    input start,
    input signed [WIDTH-1:0] x,
    input signed [WIDTH-1:0] alpha,
    input signed [WIDTH-1:0] a,
    input signed [WIDTH-1:0] b,
    output reg signed [WIDTH-1:0] x_next,
    output reg ready
);

    // FSM States
    parameter IDLE = 2'b00;
    parameter CALC = 2'b01;
    parameter DONE = 2'b10;

    reg [1:0] state; // Current state of the FSM
    reg signed [WIDTH-1:0] x_reg; // Register to hold the current value of x
    reg [7:0] iteration_count; // Register to track the number of iterations

    // Wires for intermediate computations
    wire signed [(WIDTH+FRACTIONAL_BITS)-1:0] f_prime;
    wire signed [(WIDTH+FRACTIONAL_BITS)-1:0] alpha_f_prime;

    // Step 4: IDLE State Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            x_reg <= 0;
            iteration_count <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        x_reg <= x; // Latch the initial x value
                        state <= CALC; // Transition to CALC state
                    end
                end

                CALC: begin
                    // Step 5: CALC State Logic
                    // Compute f'(x) = ((2 * a * x) >>> FRACTIONAL_BITS) + b
                    f_prime <= ((2 * a * x_reg) >>> FRACTIONAL_BITS) + b;
                    
                    // Compute alpha_f_prime = (alpha * f_prime) >>> FRACTIONAL_BITS
                    alpha_f_prime <= (alpha * f_prime) >>> FRACTIONAL_BITS;
                    
                    // Update x_reg
                    x_reg <= x_reg - alpha_f_prime;
                    
                    // Increment iteration count
                    iteration_count <= iteration_count + 1;
                    
                    // Check for convergence
                    if (iteration_count >= 255) begin // Example max iteration limit
                        state <= DONE; // Transition to DONE state
                    end
                end

                DONE: begin
                    // Step 6: DONE State Logic
                    x_next <= x_reg; // Output the final x value
                    ready <= 1; // Assert the ready signal
                    // Wait for reset to transition back to IDLE
                end
            endcase
        end
    end

endmodule