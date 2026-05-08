// Define a helper module for fixed-point multiplication
module fixed_point_multiply #(
    parameter n = 16,  // bit-width
    parameter m = 8   // fractional bits
)(
    input signed [n-1:0] a,
    input signed [n-1:0] b,
    output signed [n-1:0] result
);
    // Implement fixed-point multiplication with scaling
    assign result = (a * b) >>> m;  // Fix: Use >>> for unsigned shift
endmodule

// Define a helper module for fixed-point addition
module fixed_point_add #(
    parameter n = 16,  // bit-width
    parameter m = 8   // fractional bits
)(
    input signed [n-1:0] a,
    input signed [n-1:0] b,
    output signed [n-1:0] result
);
    // Implement fixed-point addition with scaling
    assign result = a + b;  // Fix: No scaling needed for addition
endmodule

// Define the gradient descent module
module gradient_descent_poly #(
    parameter n = 16,  // bit-width
    parameter m = 8,   // fractional bits
    parameter MAX_ITER = 10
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

    // Implementation step 1: Define the module and its parameters
    // Define the states for the finite state machine
    parameter IDLE = 2'd0;
    parameter CALC = 2'd1;
    parameter DONE = 2'd2;
    reg [1:0] state;  // current state

    // Implementation step 2: Implement the finite state machine
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= IDLE;  // reset to IDLE state
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= CALC;  // transition to CALC state
                    end
                end
                CALC: begin
                    // Implementation step 5: Implement the iteration limit and convergence condition
                    // Check for convergence condition or maximum iteration limit
                    reg [3:0] iter;  // Fix: Add a counter to track the number of iterations
                    always @(posedge clk) begin
                        if (state == CALC) begin
                            if (iter < MAX_ITER) begin
                                iter <= iter + 1;
                            end else begin
                                state <= DONE;  // transition to DONE state
                            end
                        end
                    end
                end
                DONE: begin
                    // Implementation step 6: Latch the result and assert the ready flag
                    // Latch the final x_next value
                    // Assert the ready flag
                end
            endcase
        end
    end

    // Implementation step 3: Compute the derivative f'(x)
    wire signed [n-1:0] f_prime;
    // Fix: Compute derivative using fixed-point arithmetic
    reg signed [n-1:0] temp;
    always @(*) begin
        temp = (2 * a * x) >>> m;  // Fix: Use >>> for unsigned shift
        f_prime = temp + (b >>> m);  // Fix: Add b after scaling
    end

    // Implementation step 4: Update x using the recurrence relation
    wire signed [n-1:0] x_update;
    // Fix: Compute x_update using fixed-point arithmetic
    reg signed [n-1:0] temp2;
    always @(*) begin
        temp2 = alpha * f_prime;  // Fix: Compute product using fixed-point arithmetic
        x_update = x - (temp2 >>> m);  // Fix: Use >>> for unsigned shift
    end

    // Implementation step 7: Handle reset conditions
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            x_next <= 0;  // reset x_next to 0
            ready <= 0;  // reset ready to 0
        end else begin
            case (state)
                IDLE: begin
                    x_next <= x;  // latch the initial x value
                end
                CALC: begin
                    x_next <= x_update;  // update x_next
                end
                DONE: begin
                    ready <= 1;  // assert the ready flag
                end
            endcase
        end
    end
endmodule