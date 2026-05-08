// Step 1: Define Parameters and Signals
// Define the parameters n and m for the fixed-point representation
module gradient_descent_poly #(
    parameter n = 16, // bit width of the signals
    parameter m = 8  // number of fractional bits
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

// Step 2: Implement Fixed-Point Arithmetic Operations
// Implement the fixed-point multiplication and addition operations
reg signed [2*n-1:0] temp_mult; // temporary variable for multiplication
reg signed [n-1:0] f_prime; // derivative of the function
reg signed [n-1:0] x_update; // updated value of x

// Step 3: Design the Finite State Machine (FSM)
// Define the states of the FSM
reg [1:0] state; // current state of the FSM
reg [1:0] next_state; // next state of the FSM
reg [7:0] iteration; // iteration counter

// Step 4: Implement the Iterative Update Process
// Implement the recurrence relation x_next = x - alpha * (f'(x))
reg signed [n-1:0] x_temp; // temporary variable for x

// Step 5: Handle Reset Conditions
// Handle the reset condition
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the FSM to the IDLE state
        state <= 2'b00;
        // Reset the iteration counter
        iteration <= 8'd0;
        // Reset the output
        x_next <= n'd0;
        // Reset the ready flag
        ready <= 1'b0;
    end else begin
        // Step 3: Design the Finite State Machine (FSM)
        case (state)
            2'b00: begin // IDLE state
                if (start) begin
                    // Transition to the CALC state
                    state <= 2'b01;
                    // Reset the iteration counter
                    iteration <= 8'd0;
                end
            end
            2'b01: begin // CALC state
                // Step 2: Implement Fixed-Point Arithmetic Operations
                // Multiply a and x
                temp_mult <= a * x;
                // Compute the derivative f'(x) = ((2 * a * x) >>> m) + b
                f_prime <= (temp_mult >>> m) + b;
                // Update x using the recurrence relation x_next = x - alpha * (f'(x))
                x_update <= x - (alpha * f_prime >>> m);
                // Increment the iteration counter
                iteration <= iteration + 8'd1;
                // Check for convergence
                if (iteration == 8'd10) begin
                    // Transition to the DONE state
                    state <= 2'b10;
                end else begin
                    // Stay in the CALC state
                    state <= 2'b01;
                end
            end
            2'b10: begin // DONE state
                // Output the updated value of x
                x_next <= x_update;
                // Assert the ready flag
                ready <= 1'b1;
            end
        endcase
    end
end

// Step 6: Implement the Output Logic
// Implement the output logic
always @(posedge clk) begin
    // Update x for the next iteration
    x <= x_update;
end

// Step 7: Parameterize the Module
// This module is parameterized for n-bit fixed-point arithmetic with m fractional bits
// The parameters n and m are used to define the bit widths of the signals and registers

endmodule