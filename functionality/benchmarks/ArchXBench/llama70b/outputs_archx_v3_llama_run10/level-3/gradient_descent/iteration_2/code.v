// Define the module with parameters N, M, and MAX_ITER
module gradient_descent_poly #(
    parameter N = 16, // bit-width
    parameter M = 8,  // fractional bits
    parameter MAX_ITER = 10 // maximum iteration count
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

// Step 1: Define Parameters and Signals
reg signed [N-1:0] temp_mult; // temporary result for multiplication
reg signed [N-1:0] f_prime; // derivative f'(x)

// Step 2: Implement Fixed-Point Arithmetic Operations
// Fix: Check for overflow in multiplication result
reg signed [N+M-1:0] mult_result;
always @(posedge clk) begin
    mult_result <= (2 * a * x) >>> M; // fixed-point multiplication
    if (mult_result > (2**N - 1)) begin
        temp_mult <= (2**N - 1);
    end else if (mult_result < -(2**N)) begin
        temp_mult <= -(2**N);
    end else begin
        temp_mult <= mult_result;
    end
end

// Step 3: Implement the Gradient Descent Update
reg signed [N-1:0] x_reg; // register to store x
reg signed [N-1:0] x_next_reg; // register to store x_next

// Step 4: Design the Finite State Machine (FSM)
reg [1:0] state; // FSM state register
parameter IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;

// Step 5: Implement the Convergence Condition
reg [3:0] iter_count; // iteration count register
reg convergence; // convergence flag
parameter epsilon = 0.05; // error threshold

// Step 6: Implement the Iteration Limit
always @(posedge clk) begin
    if (iter_count == MAX_ITER) begin
        convergence <= 1;
    end
end

// Step 7: Implement the Reset Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 7: Reset Logic
        state <= IDLE;
        x_reg <= 0;
        x_next_reg <= 0;
        ready <= 0;
        iter_count <= 0;
        convergence <= 0;
        temp_mult <= 0;
        f_prime <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Step 4: FSM - IDLE state
                if (start) begin
                    state <= CALC;
                    x_reg <= x;
                    iter_count <= 0;
                end
            end
            CALC: begin
                // Step 4: FSM - CALC state
                if (start) begin
                    // handle the case where start is asserted while in CALC state
                    x_reg <= x;
                    iter_count <= 0;
                end
                f_prime <= temp_mult + b; // compute derivative f'(x)
                x_next_reg <= x_reg - (alpha * f_prime) >>> M; // gradient descent update
                iter_count <= iter_count + 1;
                if (iter_count == MAX_ITER || convergence) begin
                    state <= DONE;
                end
            end
            DONE: begin
                // Step 4: FSM - DONE state
                x_next <= x_next_reg;
                ready <= 1;
            end
        endcase
    end
end

// Step 8: Implement the Output Logic
always @(posedge clk) begin
    // Step 8: Output Logic
    if (state == DONE) begin
        x_next <= x_next_reg;
        ready <= 1;
    end else begin
        ready <= 0;
    end
end

// Fix: Add a timeout counter to prevent infinite loop
reg [31:0] timeout_counter;
always @(posedge clk) begin
    if (state == CALC) begin
        timeout_counter <= timeout_counter + 1;
        if (timeout_counter > 1000) begin
            state <= DONE;
            ready <= 1;
        end
    end else begin
        timeout_counter <= 0;
    end
end

endmodule