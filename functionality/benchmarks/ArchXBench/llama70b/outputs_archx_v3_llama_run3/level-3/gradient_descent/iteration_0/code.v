// Step 1: Define the module and its parameters
module gradient_descent_poly(
    input clk,
    input rst,
    input start,
    input signed [31:0] x,
    input signed [31:0] alpha,
    input signed [31:0] a,
    input signed [31:0] b,
    output reg signed [31:0] x_next,
    output reg ready
);

// Step 1: Define the parameters n and m for the fixed-point representation
parameter n = 32;
parameter m = 16;
parameter MAX_ITER = 100; // Maximum number of iterations

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;
always @(posedge clk or negedge rst) begin
    // Step 2: Implement the reset logic
    if (~rst) begin
        // Initialize the state to IDLE
        state <= 2'd0;
    end else if (start && state == 2'd0) begin
        // Transition to CALC state on start signal
        state <= 2'd1;
    end else if (state == 2'd1) begin
        // Step 5: Implement the convergence condition
        if (abs(x_next - x) < 1'd1) begin
            // Transition to DONE state if convergence condition is met
            state <= 2'd2;
        end else if (iter_count >= MAX_ITER) begin
            // Step 6: Implement the max iterations condition
            // Transition to DONE state if max iterations are reached
            state <= 2'd2;
        end
    end else if (state == 2'd2) begin
        // Remain in DONE state until reset
        state <= 2'd2;
    end
end

// Step 3: Implement the derivative calculation
reg signed [n-1:0] f_prime;
always @(*) begin
    // Calculate the derivative f'(x) using the formula: f'(x) = ((2 * a * x) >>> m) + b
    f_prime = (2 * a * x >>> m) + b;
end

// Step 4: Implement the iterative update
reg signed [n-1:0] x_reg;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Initialize the x register
        x_reg <= 0;
    end else if (state == 2'd1) begin
        // Update the x value using the recurrence relation: x_next = x - alpha * (f'(x))
        x_reg <= x - alpha * f_prime >>> m;
    end
end

// Step 5: Implement the convergence condition
reg signed [n-1:0] x_prev;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Initialize the x_prev register
        x_prev <= 0;
    end else if (state == 2'd1) begin
        // Update the x_prev register
        x_prev <= x_reg;
    end
end

// Step 6: Implement the iteration limit
reg [7:0] iter_count;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Initialize the iteration count
        iter_count <= 0;
    end else if (state == 2'd1) begin
        // Increment the iteration count
        iter_count <= iter_count + 1;
    end
end

// Step 7: Implement the output logic
always @(*) begin
    // Step 7: Implement the output logic with a check for the DONE state
    if (state == 2'd2) begin
        // Assign the final x value to the output port x_next
        x_next = x_reg;
        // Assert the ready flag
        ready = 1'b1;
    end else begin
        // Deassert the ready flag
        ready = 1'b0;
    end
end

// Step 8: Implement the reset logic
always @(negedge rst) begin
    // Reset the internal registers and the FSM
    state <= 2'd0;
    x_reg <= 0;
    x_prev <= 0;
    iter_count <= 0;
    ready <= 1'b0;
end

// Step 9: Implement the fixed-point arithmetic
// Step 9: Already implemented in the derivative calculation and iterative update
// Using fixed-point arithmetic with scaling factors

// Step 10: Test and verify the module
// Not applicable in this design module

endmodule