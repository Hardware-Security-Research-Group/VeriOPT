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
reg signed [n-1:0] x_reg;  // Register to hold the current x value
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Reset the FSM to IDLE state
        state <= 2'b00;  // IDLE
        iter <= 0;
        x_reg <= 0;  // Initialize x_reg to 0
    end else begin
        case (state)
            2'b00: begin  // IDLE
                if (start) begin
                    // Step 4: Transition to CALC state
                    state <= 2'b01;  // CALC
                    iter <= 1;
                    x_reg <= x;  // Initialize x_reg with the input x value
                end else begin
                    state <= 2'b00;  // IDLE
                end
            end
            2'b01: begin  // CALC
                // Step 5: Compute the derivative and update x
                // Fix: Use fixed-point arithmetic for derivative computation
                wire signed [n-1:0] derivative = ((2 * a * x_reg) >>> m) + b;  // Use x_reg instead of x
                if (iter < MAX_ITER) begin
                    // Step 6: Update x using the recurrence relation
                    // Fix: Use fixed-point arithmetic for x update
                    // Fix: Assign x_reg in a separate always block
                end else begin
                    state <= 2'b10;  // DONE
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

// Step 7: Assign x_reg in a separate always block
// Fix: Assign x_reg in a separate always block to avoid syntax errors
always @(posedge clk) begin
    if (state == 2'b01 && iter < MAX_ITER) begin
        // Step 6: Update x using the recurrence relation
        // Fix: Use fixed-point arithmetic for x update
        x_reg <= x_reg - (alpha * ((2 * a * x_reg) >>> m) + (alpha * b));  // Update x_reg
        iter <= iter + 1;
    end
end

// Step 10: Output the final result
always @(posedge clk or posedge rst) begin
    if (rst) begin
        x_next <= 0;
    end else if (state == 2'b10) begin
        // Fix: Use fixed-point arithmetic for x_next output
        x_next <= x_reg;  // Output the final x value
    end else begin
        x_next <= x_next;
    end
end

// Step 11: Implement reset logic to reset the internal registers and FSM
always @(posedge rst) begin
    // Fix: Reset the internal registers and FSM
    state <= 2'b00;  // IDLE
    iter <= 0;
    x_next <= 0;
    ready <= 0;
    x_reg <= 0;  // Reset x_reg to 0
end

endmodule