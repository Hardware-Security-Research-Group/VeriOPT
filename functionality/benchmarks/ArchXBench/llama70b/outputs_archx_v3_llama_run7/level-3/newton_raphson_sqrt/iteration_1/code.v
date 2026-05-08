// Step 1: Define the module and its parameters
module sqrt_newton_raphson_fixedpoint
#(parameter n = 32, parameter m = 16, parameter max_iter = 10)
(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

// Fix: Define the parameters n, m, and max_iter in the module
//      to match the names used in the testbench
//      (previously defined as N, M, and ITER_MAX)

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 8: Implement the reset logic
        state <= 2'b00; // Reset the FSM state to IDLE
        sqrt_result <= 0; // Reset the output register
        ready <= 1'b0; // Reset the ready flag
    end else begin
        case (state)
            2'b00: begin // IDLE state
                // Step 6: Implement the input latching and initialization
                if (start) begin
                    state <= 2'b01; // Transition to CALC state
                end else begin
                    state <= 2'b00; // Stay in IDLE state
                end
            end
            2'b01: begin // CALC state
                // Step 3: Implement the Newton-Raphson iterative method
                // Step 4: Implement the convergence checking
                // Step 7: Implement the iteration limit checking
                if (ready) begin
                    state <= 2'b10; // Transition to DONE state
                end else begin
                    state <= 2'b01; // Stay in CALC state
                end
            end
            2'b10: begin // DONE state
                // Step 5: Implement the output generation
                if (rst) begin
                    state <= 2'b00; // Transition to IDLE state on reset
                end else begin
                    state <= 2'b10; // Stay in DONE state
                end
            end
        endcase
    end
end

// Step 3: Implement the Newton-Raphson iterative method
reg [n-1:0] X_reg;
reg [n-1:0] y_n;
reg [n-1:0] y_n_plus_1;
always @(posedge clk) begin
    if (start) begin
        X_reg <= X; // Latch the input X
        y_n <= X_reg; // Initialize the estimate
    end else if (state == 2'b01) begin
        // Calculate the next estimate using Newton-Raphson's method
        // Division operation using a shift operation
        y_n_plus_1 <= (y_n + (X_reg >> m) / (y_n >> m)) >> 1;
        y_n <= y_n_plus_1; // Update the estimate
    end
end

// Step 4: Implement the convergence checking
reg [n-1:0] diff;
always @(posedge clk) begin
    if (state == 2'b01) begin
        // Calculate the difference between the current and previous estimates
        diff <= (y_n_plus_1 > y_n) ? (y_n_plus_1 - y_n) : (y_n - y_n_plus_1);
        if (diff < 1) begin // Convergence criteria
            ready <= 1'b1; // Set the ready flag
        end else begin
            ready <= 1'b0; // Clear the ready flag
        end
    end else begin
        ready <= 1'b0; // Clear the ready flag
    end
end

// Step 5: Implement the output generation
always @(posedge clk) begin
    if (state == 2'b10) begin
        sqrt_result <= y_n; // Assign the final estimate to the output register
    end
end

// Step 6: Implement the input latching and initialization
reg [n-1:0] iter;
always @(posedge clk) begin
    if (start) begin
        iter <= 1'b0; // Initialize the iteration counter
    end else if (state == 2'b01) begin
        iter <= iter + 1'b1; // Increment the iteration counter
    end
end

// Step 7: Implement the iteration limit checking
always @(posedge clk) begin
    if (state == 2'b01) begin
        if (iter >= max_iter) begin // Iteration limit checking
            ready <= 1'b1; // Set the ready flag
        end
    end
end

// Step 8: Implement the reset logic
always @(posedge rst) begin
    state <= 2'b00; // Reset the FSM state to IDLE
    sqrt_result <= 0; // Reset the output register
    ready <= 1'b0; // Reset the ready flag
    X_reg <= 0; // Reset the input register
    y_n <= 0; // Reset the estimate register
    iter <= 0; // Reset the iteration counter
end

endmodule