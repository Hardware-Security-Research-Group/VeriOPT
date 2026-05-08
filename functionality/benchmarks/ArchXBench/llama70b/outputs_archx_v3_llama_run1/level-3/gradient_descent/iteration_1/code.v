// Step 1: Define the parameters and signals
module gradient_descent_poly #(
    parameter n = 16,  // Total number of bits
    parameter m = 8,   // Number of fractional bits
    parameter MAX_ITER = 10  // Maximum number of iterations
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

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;  // IDLE, CALC, DONE
reg [n-1:0] iter;  // Iteration counter
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Reset the FSM to IDLE state
        state <= 2'b00;  // IDLE
        iter <= 0;
    end else begin
        case (state)
            2'b00: begin  // IDLE
                if (start) begin
                    // Step 4: Transition to CALC state
                    state <= 2'b01;  // CALC
                    iter <= 1;
                end else begin
                    state <= 2'b00;  // IDLE
                end
            end
            2'b01: begin  // CALC
                // Step 5: Compute the derivative and update x
                // Fix: Use fixed-point arithmetic for derivative computation
                wire signed [n-1:0] derivative = ((2 * a * x) >>> m) + b;
                reg signed [n-1:0] x_reg;
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        x_reg <= 0;
                    end else if (state == 2'b01) begin
                        // Step 6: Update x using the recurrence relation
                        // Fix: Use fixed-point arithmetic for x update
                        x_reg <= x - (alpha * ((2 * a * x) >>> m) + (alpha * b));
                    end else begin
                        x_reg <= x_reg;
                    end
                end
                // Step 7: Check for convergence or maximum iterations
                if (iter == MAX_ITER) begin
                    // Step 8: Transition to DONE state
                    state <= 2'b10;  // DONE
                end else begin
                    state <= 2'b01;  // CALC
                    iter <= iter + 1;
                end
            end
            2'b10: begin  // DONE
                // Step 9: Output the final result and assert ready flag
                ready <= 1'b1;
                state <= 2'b10;  // DONE
            end
        endcase
    end
end

// Step 10: Output the final result
always @(posedge clk or posedge rst) begin
    if (rst) begin
        x_next <= 0;
    end else if (state == 2'b10) begin
        // Fix: Use fixed-point arithmetic for x_next output
        x_next <= x_reg;
    end else begin
        x_next <= x_next;
    end
end

// Step 11: Implement compute_expected function using fixed-point arithmetic
// Fix: Replace real type with fixed-point representation
function signed [n-1:0] compute_expected;
    input signed [n-1:0] x0;
    input signed [n-1:0] alpha;
    input signed [n-1:0] a;
    input signed [n-1:0] b;
    integer iter;
    signed [n-1:0] x_temp;
    begin
      x_temp = x0;
      for (iter = 0; iter < MAX_ITER; iter = iter + 1) begin
        x_temp = x_temp - (alpha * ((2 * a * x_temp) >>> m) + (alpha * b));
      end
      compute_expected = x_temp;
    end
endfunction

// Step 12: Implement reset logic to reset the internal registers and FSM
always @(posedge rst) begin
    // Fix: Reset the internal registers and FSM
    state <= 2'b00;  // IDLE
    iter <= 0;
    x_next <= 0;
    ready <= 0;
end

endmodule