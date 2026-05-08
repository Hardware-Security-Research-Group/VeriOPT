// Step 1: Define Parameters and Signals
// Fix: Added parameters N, M, and ITER_MAX
module sqrt_newton_raphson_fixedpoint(
    parameter N = 16, // bit-width
    parameter M = 8,  // fractional bits
    parameter ITER_MAX = 10, // maximum number of iterations
    input wire clk,
    input wire rst,
    input wire start,
    input wire [N-1:0] X,
    output wire [N-1:0] sqrt_result,
    output wire ready
);

// Step 2: Implement Finite State Machine (FSM)
parameter IDLE = 2'b00;
parameter CALC = 2'b01;
parameter DONE = 2'b10;
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement Input Latching and Initialization
reg [N-1:0] X_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin // Step 7: Implement Reset Logic
        X_reg <= {N{1'b0}};
    end else if (start) begin
        X_reg <= X; // Step 3: Latch the input X when start is asserted
    end
end

// Step 4: Implement Newton-Raphson Iterative Formula
reg [N-1:0] y; // N-bit register for intermediate calculations
reg [N-1:0] y_next;
reg [3:0] iteration;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        y <= {N{1'b0}}; // Initialize y to 0
        iteration <= {4{1'b0}};
    end else if (state == CALC) begin
        if (iteration < ITER_MAX) begin // Check for maximum number of iterations
            y_next = (y + (X_reg / y)) / 2; // Step 4: Implement Newton-Raphson iterative formula
            y <= y_next;
            iteration <= iteration + 1;
        end else begin
            state <= DONE;
        end
    end
end

// Step 5: Implement Convergence Checking
reg [N-1:0] y_prev;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        y_prev <= {N{1'b0}};
    end else if (state == CALC) begin
        y_prev <= y; // Store the previous value of y
    end
end
reg convergence;
always @(*) begin
    if (y == y_prev) begin // Step 5: Check for convergence
        convergence = 1'b1;
    end else begin
        convergence = 1'b0;
    end
end

// Step 6: Implement Output Generation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sqrt_result <= {N{1'b0}};
        ready <= 1'b0;
    end else if (state == DONE) begin
        sqrt_result <= y; // Step 6: Generate the output sqrt_result
        ready <= 1'b1;
    end
end

// Step 2: Implement Finite State Machine (FSM)
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= IDLE; // Step 7: Implement Reset Logic
    end else begin
        state <= next_state;
    end
end
always @(*) begin
    case (state)
        IDLE: begin
            if (start) begin
                next_state = CALC; // Step 2: Transition from IDLE to CALC when start is asserted
            end else begin
                next_state = IDLE;
            end
        end
        CALC: begin
            if (convergence || iteration >= ITER_MAX) begin
                next_state = DONE; // Step 2: Transition from CALC to DONE when convergence is reached or maximum iterations
            end else begin
                next_state = CALC;
            end
        end
        DONE: begin
            next_state = DONE; // Step 2: Stay in DONE state until reset
        end
    endcase
end

endmodule