// Step 1: Define the module and its parameters
module gradient_descent_poly(
    input clk,
    input rst,
    input start,
    input signed [15:0] x,
    input signed [15:0] alpha,
    input signed [15:0] a,
    input signed [15:0] b,
    output reg signed [15:0] x_next,
    output reg ready
);

// Step 2: Implement the finite state machine (FSM)
// Define the states of the FSM
parameter IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;
reg [1:0] state; // Register to store the current state of the FSM
reg [1:0] next_state; // Register to store the next state of the FSM

// Step 3: Implement the derivative calculation
// Calculate the derivative f'(x) using the formula f'(x) = ((2 * a * x) >>> m) + b
wire signed [31:0] derivative; // Wire to store the derivative
assign derivative = (2 * a * x) + b;

// Step 4: Implement the iterative update
// Update the value of x using the recurrence relation x_next = x - alpha * (f'(x))
wire signed [31:0] update; // Wire to store the update value
assign update = x - (alpha * derivative);

// Step 5: Implement the convergence condition
// Define the convergence condition based on the change in x or the maximum number of iterations
parameter MAX_ITER = 16'd100; // Maximum number of iterations
reg [15:0] iterations; // Register to store the number of iterations
reg [15:0] previous_x; // Register to store the previous value of x

// Step 6: Implement the output logic
// Output the final value of x_next when the convergence condition is met
always @(posedge clk or negedge rst) begin
    if (~rst) begin // Reset the registers to their initial values
        // Step 7: Implement the reset logic
        state <= IDLE;
        x_next <= 0;
        ready <= 0;
        iterations <= 0;
        previous_x <= 0;
    end else begin
        // Step 2: Implement the finite state machine (FSM)
        // State transitions based on the start signal and the convergence condition
        case (state)
            IDLE: begin
                if (start) begin
                    // Transition to the CALC state when the start signal is asserted
                    state <= CALC;
                    iterations <= 0;
                    previous_x <= x;
                end else begin
                    state <= IDLE;
                end
            end
            CALC: begin
                if (iterations < MAX_ITER) begin
                    // Update the value of x using the recurrence relation
                    x_next <= update[15:0];
                    iterations <= iterations + 1;
                    previous_x <= x_next;
                    state <= CALC;
                end else begin
                    // Transition to the DONE state when the convergence condition is met
                    state <= DONE;
                    ready <= 1;
                end
            end
            DONE: begin
                // Output the final value of x_next and assert the ready flag
                x_next <= x_next;
                ready <= 1;
            end
        endcase
    end
end

endmodule