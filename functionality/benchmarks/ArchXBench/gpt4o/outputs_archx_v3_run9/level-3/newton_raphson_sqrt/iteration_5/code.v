module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16,    // Total number of bits
    parameter M = 8,     // Number of fractional bits
    parameter ITER_MAX = 20  // Further increased maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

    // FSM State Definitions
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } state_t;
    state_t fsm_state, next_state;

    // Registers and Wires
    reg [N-1:0] y, y_next;         // Current and next estimate for the square root
    reg [N-1:0] X_reg;             // Latched input value
    reg [N+M-1:0] dividend;        // Temporary storage for scaled division
    reg [4:0] iteration_count;     // Iteration counter (sufficient for reasonable limits)

    // Step 3: Input Latching and Initialization (IDLE State)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            fsm_state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
            y <= 0;
            X_reg <= 0;
            iteration_count <= 0;
        end else begin
            fsm_state <= next_state;
            if (fsm_state == IDLE && start) begin
                X_reg <= X;                 
                // **Fix: Further refine initial estimate**
                if (X < (1 << M)) 
                    y <= 1 << (M/2);       // Initial estimate for small numbers
                else if (X < (1 << (M+1)))
                    y <= 1 << (M/2 + 1);   // Better initial estimate for mid-range
                else
                    y <= X >> 1;           // Initial estimate for larger numbers
                iteration_count <= 0;
            end
        end
    end

    // Step 4: Iterative Calculation (CALC State)
    always @(posedge clk) begin
        if (fsm_state == CALC) begin
            // Perform fixed-point division and update y_next
            dividend <= X_reg << M;         // Scale X for division
            y_next <= (y + (dividend / y)) >> 1; // Newton-Raphson step

            // Check for convergence or max iterations
            if (y_next == y || iteration_count >= ITER_MAX) begin
                next_state <= DONE;
            end else begin
                y <= y_next;
                iteration_count <= iteration_count + 1;
            end
        end
    end

    // Step 5: Output Result (DONE State)
    always @(posedge clk) begin
        if (fsm_state == DONE) begin
            sqrt_result <= y;        // Set output to final y value
            ready <= 1;              // Indicate readiness
        end else begin
            ready <= 0;
        end
    end

    // Step 6: Reset Logic
    // Already handled in the IDLE state initialization

    // Step 8: FSM Implementation
    always @(*) begin
        next_state = fsm_state;      // Default to the current state
        case (fsm_state)
            IDLE: begin
                if (start) begin
                    next_state = CALC; // Move to CALC state on start
                end
            end
            CALC: begin
                // Transition logic handled in the always block
            end
            DONE: begin
                // Remain in DONE state until reset
            end
        endcase
    end

    // Step 9: Convergence Checking Logic
    // Implemented within the CALC state logic

    // Step 10: Output and Ready Signal Logic
    // Implemented within the DONE state logic

endmodule