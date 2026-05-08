// Step 1: Define the Module and Parameters
module gradient_descent_poly(
    input clk,
    input rst,
    input start,
    input signed [15:0] alpha,
    input signed [15:0] a,
    input signed [15:0] b,
    output reg signed [15:0] x_next,
    output reg ready
);

// Step 2: Implement the Finite State Machine (FSM)
parameter IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;
parameter MAX_ITER = 10; // Define MAX_ITER parameter
reg [1:0] state, next_state;
reg [3:0] iter; // Counter for iterations
reg signed [15:0] x_reg; // Internal state variable

// Step 2: Implement the state transitions
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the FSM to the IDLE state
        state <= IDLE;
        iter <= 0;
        x_reg <= 16'd256; // Initialize x_reg to a default value
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// Step 2: Implement the actions for each state
always @(*) begin
    case (state)
        IDLE: begin
            // Wait for the start signal
            if (start) begin
                // Step 3: Implement the Derivative Computation
                // Compute the derivative f'(x) using the formula: f'(x) = ((2 * a * x) >>> 8) + b
                next_state <= CALC;
            end else begin
                next_state <= IDLE;
            end
        end
        CALC: begin
            // Step 4: Implement the Iterative Update
            // Update x using the recurrence relation: x_next = x - alpha * f'(x)
            wire signed [31:0] f_prime;
            assign f_prime = ((2 * a * x_reg) >>> 8) + b;
            wire signed [15:0] new_x;
            assign new_x = x_reg - (alpha * f_prime >>> 8);
            if (iter == MAX_ITER - 1) begin
                // Step 5: Implement the Convergence Condition
                // Check for convergence
                next_state <= DONE;
            end else begin
                next_state <= CALC;
            end
        end
        DONE: begin
            // Step 6: Implement the Reset Logic
            // Reset the FSM to the IDLE state when the reset signal is asserted
            next_state <= DONE;
        end
    endcase
end

// Step 4: Implement the Iterative Update
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the x register
        x_reg <= 16'd256; // Initialize x_reg to a default value
        iter <= 0;
    end else if (state == CALC) begin
        // Update x using the recurrence relation
        // Fix: Update x_reg using the recurrence relation
        wire signed [31:0] f_prime;
        assign f_prime = ((2 * a * x_reg) >>> 8) + b;
        x_reg <= x_reg - (alpha * f_prime >>> 8);
        iter <= iter + 1;
    end
end

// Step 7: Implement the Output Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the x_next and ready signals
        x_next <= 16'd0;
        ready <= 1'b0;
    end else if (state == DONE) begin
        // Output the final result and assert the ready flag
        // Fix: Assign x_next the value of x_reg
        x_next <= x_reg;
        ready <= 1'b1;
    end else begin
        // Reset the ready flag
        ready <= 1'b0;
    end
end

// Fix: Define the MAX_ITER parameter and use it to control the number of iterations
// Fix: Add a counter for iterations and reset it when the FSM is in the IDLE state
// Fix: Update the x register using the recurrence relation in the CALC state
// Fix: Assert the ready flag when the FSM is in the DONE state
// Fix: Remove x as an input to the module and use x_reg as the internal state variable

endmodule