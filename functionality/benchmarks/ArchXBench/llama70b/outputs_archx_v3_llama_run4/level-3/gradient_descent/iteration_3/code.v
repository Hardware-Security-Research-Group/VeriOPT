// Define the module and its parameters
module gradient_descent_poly #(
    parameter N = 16, // Bit-width of the input and output signals
    parameter M = 8,  // Number of fractional bits
    parameter MAX_ITER = 10 // Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input signed [N-1:0] x,
    input signed [N-1:0] alpha,
    input signed [N-1:0] a,
    input signed [N-1:0] b,
    output reg signed [N-1:0] x_next,
    output reg ready
);

// Implement the finite state machine (FSM)
// Define the states of the FSM
parameter IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;
reg [1:0] state; // Register to store the current state of the FSM
reg [1:0] next_state; // Register to store the next state of the FSM

// Implement the derivative calculation
// Calculate the derivative f'(x) using the formula f'(x) = ((2 * a * x) >>> m) + b
wire signed [31:0] derivative_temp; // Temporary wire to store the derivative
assign derivative_temp = (2 * a * x);
wire signed [N-1:0] derivative; // Wire to store the derivative
assign derivative = derivative_temp[(M + N - 1):M] + b; // Scale the derivative

// Implement the iterative update
// Update the value of x using the recurrence relation x_next = x - alpha * (f'(x))
wire signed [31:0] update_temp; // Temporary wire to store the update value
assign update_temp = (alpha * derivative_temp);
wire signed [N-1:0] update; // Wire to store the update value
assign update = x - update_temp[(M + N - 1):M]; // Scale the update value

// Implement the convergence condition
// Define the convergence condition based on the change in x or the maximum number of iterations
reg [15:0] iterations; // Register to store the number of iterations
reg [N-1:0] previous_x; // Register to store the previous value of x
reg convergence_met; // Register to store the convergence status

// Implement the output logic
// Output the final value of x_next when the convergence condition is met
always @(posedge clk or negedge rst) begin
    if (~rst) begin // Reset the registers to their initial values
        // Step 7: Implement the reset logic
        state <= IDLE;
        x_next <= 0;
        ready <= 0;
        iterations <= 0;
        previous_x <= 0;
        convergence_met <= 0;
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
                    x_next <= update;
                    iterations <= iterations + 1;
                    previous_x <= x_next;
                    // Check for convergence
                    if (abs(x_next - previous_x) < (1 << (M - 1))) begin
                        convergence_met <= 1;
                        state <= DONE;
                        ready <= 1;
                    end else begin
                        state <= CALC;
                    end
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

// Implement the reset logic
// Reset the FSM to the IDLE state when the rst signal is asserted
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Reset the registers to their initial values
        state <= IDLE;
        x_next <= 0;
        ready <= 0;
        iterations <= 0;
        previous_x <= 0;
        convergence_met <= 0;
    end
end

// Add a timeout counter to prevent infinite loops
reg [31:0] timeout_counter;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        timeout_counter <= 0;
    end else if (state == IDLE) begin
        timeout_counter <= 0;
    end else if (timeout_counter == 1000) begin
        // Timeout occurred, assert ready and output current value of x_next
        ready <= 1;
        x_next <= x;
    end else begin
        timeout_counter <= timeout_counter + 1;
    end
end

endmodule