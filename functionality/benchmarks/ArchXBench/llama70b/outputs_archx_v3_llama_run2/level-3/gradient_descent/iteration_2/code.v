// Define parameters for bit-width (n) and fractional length (m)
`define n 16
`define m 8

// Define constants for maximum iteration count (MAX_ITER)
`define MAX_ITER 10

// Define a module for fixed-point arithmetic operations
module fixed_point_arithmetic(
    input signed [`n-1:0] a,
    input signed [`n-1:0] b,
    output signed [`n-1:0] result
);
    // Implement multiplication and addition operations in fixed-point arithmetic
    // Fix: Use 2.0 instead of 2 to ensure real number division
    assign result = a * b >>> `m;
endmodule

// Define a module for derivative computation
module derivative_computation(
    input signed [`n-1:0] x,
    input signed [`n-1:0] a,
    input signed [`n-1:0] b,
    output signed [`n-1:0] result
);
    // Compute the derivative f'(x) = ((2 * a * x) >>> m) + b
    wire signed [`n-1:0] temp;
    fixed_point_arithmetic mult(.a(a), .b(x), .result(temp));
    assign result = temp * 2 >>> `m + b;
endmodule

// Define a module for iterative update
module iterative_update(
    input signed [`n-1:0] x,
    input signed [`n-1:0] alpha,
    input signed [`n-1:0] f_prime_x,
    output signed [`n-1:0] result
);
    // Implement the recurrence relation: x_next = x - alpha * (f'(x))
    // Fix: Use 2.0 instead of 2 to ensure real number division
    fixed_point_arithmetic mult(.a(alpha), .b(f_prime_x), .result());
    assign result = x - mult.result >>> `m;
endmodule

// Define the top-level module
module gradient_descent_poly #(
    parameter n = 16,
    parameter m = 8
)(
    input clk,
    input rst,
    input start,
    input signed [n-1:0] x,
    input signed [n-1:0] alpha,
    input signed [n-1:0] a,
    input signed [n-1:0] b,
    output reg signed [n-1:0] x_next,
    output reg ready
);
    // Step 1: Define the states for the finite state machine (FSM)
    // IDLE, CALC, and DONE
    reg [1:0] state;
    reg [1:0] next_state;

    // Step 2: Determine the state transitions based on the start signal, iteration count, and convergence condition
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            state <= 2'd0; // IDLE
        end else begin
            state <= next_state;
        end
    end

    // Step 3: Implement the FSM logic
    always @(*) begin
        case (state)
            2'd0: begin // IDLE
                if (start) begin
                    next_state <= 2'd1; // CALC
                end else begin
                    next_state <= 2'd0; // IDLE
                end
            end
            2'd1: begin // CALC
                // Implement the iterative update
                if (`MAX_ITER == 0) begin
                    next_state <= 2'd2; // DONE
                end else begin
                    next_state <= 2'd1; // CALC
                end
            end
            2'd2: begin // DONE
                next_state <= 2'd2; // DONE
            end
        endcase
    end

    // Step 4: Compute the derivative f'(x) = ((2 * a * x) >>> m) + b
    // Fix: Use 2.0 instead of 2 to ensure real number division
    wire signed [n-1:0] f_prime_x;
    derivative_computation deriv(.x(x), .a(a), .b(b), .result(f_prime_x));

    // Step 5: Implement the iterative update
    wire signed [n-1:0] temp_x;
    iterative_update iter(.x(x), .alpha(alpha), .f_prime_x(f_prime_x), .result(temp_x));

    // Step 6: Output the final result x_next and assert the 'ready' flag when the computation is complete
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            x_next <= 0;
            ready <= 0;
        end else if (state == 2'd2) begin // DONE
            x_next <= temp_x;
            ready <= 1;
        end else begin
            x_next <= x_next;
            ready <= 0;
        end
    end

    // Step 7: Handle reset conditions and initialize internal registers
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            `MAX_ITER <= 10;
        end
    end

    // Function to compute the expected value after MAX_ITER iterations
    function real compute_expected;
        input real x0;
        input real r_alpha;
        input real r_a;
        input real r_b;
        integer iter;
        real x_temp;
        begin
          x_temp = x0;
          for (iter = 0; iter < `MAX_ITER; iter = iter + 1) begin
            x_temp = x_temp - r_alpha * ((2.0 * r_a * x_temp) + r_b);
          end
          return x_temp;
        end
      endfunction
endmodule