`timescale 1ns/1ps

// Helper module for fixed-point multiplication
module fixed_point_mult #(parameter WIDTH = 16, parameter FRACTIONAL_BITS = 8) (
    input signed [WIDTH-1:0] a,
    input signed [WIDTH-1:0] b,
    output signed [(2*WIDTH)-1:0] result
);
    assign result = a * b;
endmodule

module gradient_descent_poly #(
    parameter WIDTH = 16,               // Parameter for bit width
    parameter FRACTIONAL_BITS = 8,      // Parameter for fractional bits
    parameter MAX_ITER = 1000           // Maximum number of iterations
) (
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

    // FSM state declaration
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } state_t;
    
    state_t current_state, next_state;

    // Registers for internal calculations
    reg signed [WIDTH-1:0] x_current;
    reg signed [(2*WIDTH)-1:0] gradient;
    reg signed [(2*WIDTH)-1:0] gradient_scaled;
    reg signed [(2*WIDTH)-1:0] alpha_gradient;
    integer iteration_count;

    // Instantiate fixed-point multiplier
    fixed_point_mult #(WIDTH, FRACTIONAL_BITS) mult_inst (
        .a(2 * a),
        .b(x_current),
        .result(gradient)
    );

    // Combinational logic for next state and output logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                ready = 0;
                if (start) begin
                    next_state = CALC;
                end else begin
                    next_state = IDLE;
                end
            end

            CALC: begin
                // Calculate gradient: f'(x) = ((2 * a * x) >>> m) + b
                gradient_scaled = gradient >>> FRACTIONAL_BITS;
                gradient_scaled = gradient_scaled + b;
                
                // Calculate x_next: x_next = x_current - alpha * (f'(x) >>> m)
                alpha_gradient = (alpha * gradient_scaled) >>> FRACTIONAL_BITS;
                x_next = x_current - alpha_gradient[WIDTH-1:0];

                if (iteration_count >= MAX_ITER) begin
                    next_state = DONE;
                end else begin
                    next_state = CALC;
                end
            end

            DONE: begin
                ready = 1;
                next_state = DONE; // Remain in DONE until reset
            end

            default: next_state = IDLE;
        endcase
    end

    // Sequential logic for state transitions and updates
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= IDLE;
            x_current <= 0;
            iteration_count <= 0;
        end else begin
            current_state <= next_state;

            if (current_state == IDLE && start) begin
                x_current <= x;
                iteration_count <= 0;
            end else if (current_state == CALC) begin
                x_current <= x_next;
                iteration_count <= iteration_count + 1;
            end
        end
    end

endmodule