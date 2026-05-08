// Define a module to perform the square root calculation using Newton-Raphson's method with fixed-point arithmetic
module sqrt_newton_raphson_fixedpoint(
    input clk,
    input rst,
    input start,
    input [31:0] X,
    output reg [31:0] sqrt_result,
    output reg ready
);

// Define the parameters for the module
parameter N = 32; // bit-width
parameter M = 16; // fractional bits
parameter ITER_MAX = 10; // iteration limit

// Define the states of the finite state machine (FSM)
parameter IDLE = 2'd0;
parameter CALC = 2'd1;
parameter DONE = 2'd2;

// Define the registers to store the current state and the input value
reg [1:0] state;
reg [31:0] X_reg;

// Step 1: Define the module and its parameters
// (This step is already accomplished by defining the module and its parameters above)

// Step 2: Implement the finite state machine (FSM)
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the state to IDLE when the reset signal is activated
        state <= IDLE;
    end else begin
        case (state)
            IDLE: begin
                // Transition to CALC when the start signal is activated
                if (start) begin
                    state <= CALC;
                end
            end
            CALC: begin
                // Transition to DONE when the calculation is complete
                if (ready) begin
                    state <= DONE;
                end
            end
            DONE: begin
                // Stay in DONE state until the reset signal is activated
            end
        endcase
    end
end

// Step 3: Latch the input X and initialize the algorithm
always @(posedge clk) begin
    if (start) begin
        // Latch the input X when the start signal is activated
        X_reg <= X;
    end
end

// Step 4: Implement the Newton-Raphson iteration
reg [31:0] y;
reg [31:0] y_next;
reg [31:0] temp;
always @(posedge clk) begin
    if (state == CALC) begin
        // Initialize the estimate of the square root to half of the input value
        if (y == 0) begin
            y <= X_reg >> 1;
        end else begin
            // Perform the Newton-Raphson iteration
            // Use a division algorithm to perform floating-point division
            temp <= (X_reg << M) / y; // scale X_reg to avoid overflow
            y_next <= (y + temp) >> (M + 1); // scale down y_next to avoid overflow
            y <= y_next;
        end
    end
end

// Step 5: Implement convergence checking and iteration limit
reg [7:0] iteration;
always @(posedge clk) begin
    if (state == CALC) begin
        // Increment the iteration counter
        iteration <= iteration + 1;
        // Check for convergence
        if (iteration >= ITER_MAX || (y_next == y)) begin
            // Assert the ready signal when the calculation is complete
            ready <= 1;
        end
    end else begin
        // Reset the iteration counter and the ready signal
        iteration <= 0;
        ready <= 0;
    end
end

// Step 6: Output the final approximation and assert the ready flag
always @(posedge clk) begin
    if (ready) begin
        // Output the final approximation of the square root
        sqrt_result <= y;
    end
end

// Step 7: Handle reset conditions and clock timing
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the registers when the reset signal is activated
        state <= IDLE;
        X_reg <= 0;
        y <= 0;
        iteration <= 0;
        ready <= 0;
        sqrt_result <= 0;
    end
end

// Step 8: Parameterize the design for flexibility
// (This step is already accomplished by defining the parameters at the top of the module)
// Fix: Added parameter ITER_MAX, N and M to the module
// Fix: Updated the iteration limit check to use ITER_MAX instead of hardcoded value

// Additional implementation: handle the case where the input X is zero
always @(posedge clk) begin
    if (X_reg == 0) begin
        // Output zero when the input X is zero
        sqrt_result <= 0;
        ready <= 1;
    end
end

// Additional implementation: handle the case where the input X is negative
always @(posedge clk) begin
    if (X_reg[31] == 1'b1) begin
        // Output an error value when the input X is negative
        sqrt_result <= 32'hffffffff;
        ready <= 1;
    end
end

endmodule