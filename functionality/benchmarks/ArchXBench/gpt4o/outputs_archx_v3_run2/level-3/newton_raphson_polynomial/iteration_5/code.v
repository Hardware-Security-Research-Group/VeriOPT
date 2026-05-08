`timescale 1ns/1ps

// Define the top-level module for Newton-Raphson Polynomial Root Finding
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 16, // Total bit-width
    parameter FRAC = 8,   // Fractional bits
    parameter MAX_ITER = 50 // Maximum number of iterations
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

    // Declare internal parameters and state encoding for FSM
    localparam IDLE = 2'b00, CALC = 2'b01, VERIFY = 2'b10, DONE = 2'b11;

    // Internal Registers and Wires
    reg [WIDTH-1:0] current_x, next_x;
    reg signed [WIDTH-1:0] p_value, p_prime_value, inv_p_prime;
    reg [WIDTH-1:0] iter_count;
    reg [1:0] state, next_state;
    reg converged;
    
    // Debugging: Monitor internal signals
    // Uncomment the following line to enable debug outputs
    // `define DEBUG

    // IDLE State: Wait for the 'start' signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            ready <= 1'b0;
            valid <= 1'b0;
            current_x <= 0;
            iter_count <= 0;
        end else begin
            state <= next_state;
        end
    end

    // FSM State Transitions
    always @(*) begin
        case (state)
            IDLE: begin
                if (start) begin
                    next_state = CALC;
                end else begin
                    next_state = IDLE;
                end
            end
            CALC: begin
                if (converged) begin
                    next_state = VERIFY;
                end else begin
                    next_state = CALC;
                end
            end
            VERIFY: begin
                next_state = DONE;
            end
            DONE: begin
                if (!start) begin
                    next_state = IDLE;
                end else begin
                    next_state = DONE;
                end
            end
            default: next_state = IDLE;
        endcase
    end

    // CALC State: Perform Newton-Raphson Iterative Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_x <= 0;
            next_x <= 0;
            p_value <= 0;
            p_prime_value <= 0;
            inv_p_prime <= 0;
            iter_count <= 0;
            converged <= 0;
        end else if (state == CALC) begin
            if (iter_count == 0) begin
                current_x <= x_init; // Initialize current_x with x_init at the first iteration
            end
            
            // Evaluate p(x) using Horner's method
            p_value <= coeff0 + ((current_x * (coeff1 + ((current_x * (coeff2 + ((current_x * coeff3) >> FRAC))) >> FRAC))) >> FRAC);
            // Evaluate p'(x)
            p_prime_value <= coeff1 + ((2 * coeff2 * current_x) >> FRAC) + ((3 * coeff3 * (current_x * current_x) >> FRAC) >> FRAC);
            
            // Calculate the reciprocal of p'(x) if it's not zero
            if (p_prime_value != 0) begin
                inv_p_prime <= fixed_point_division(1 << FRAC, p_prime_value); // Implement proper division
                // Newton-Raphson Update
                next_x <= current_x - ((p_value * inv_p_prime) >> FRAC);
                // Update the current x for next iteration
                current_x <= next_x;
            end
            
            // Check for convergence
            if (iter_count >= MAX_ITER || p_value < (1 << (FRAC-2))) begin
                converged <= 1'b1;
            end else begin
                iter_count <= iter_count + 1;
            end

            // Debugging: Output internal signal values
            `ifdef DEBUG
            $display("Iteration: %d, current_x: %d, p_value: %d, p_prime_value: %d, inv_p_prime: %d, next_x: %d", 
                     iter_count, current_x, p_value, p_prime_value, inv_p_prime, next_x);
            `endif
        end
    end

    // Verify State: Perform root verification
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid <= 1'b0;
        end else if (state == VERIFY) begin
            // Check if the candidate root satisfies the condition
            if (p_value < (1 << (FRAC-2))) begin
                valid <= 1'b1;
            end else begin
                valid <= 1'b0;
            end
        end
    end

    // DONE State: Latch the computed root and set ready flag
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            root <= 0;
            ready <= 1'b0;
        end else if (state == DONE) begin
            root <= current_x;
            ready <= 1'b1;
        end
    end

    // Helper function for fixed-point division
    function [WIDTH-1:0] fixed_point_division(input signed [WIDTH-1:0] numerator, input signed [WIDTH-1:0] denominator);
        // Implement a simple fixed-point division using extended precision
        reg signed [2*WIDTH-1:0] temp;
        begin
            if (denominator != 0) begin
                temp = (numerator << FRAC) / denominator;
                fixed_point_division = temp[WIDTH-1:0];
            end else begin
                fixed_point_division = 0; // Handle division by zero
            end
        end
    endfunction

endmodule