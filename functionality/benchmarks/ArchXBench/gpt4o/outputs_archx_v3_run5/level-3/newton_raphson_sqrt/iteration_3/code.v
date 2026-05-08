module sqrt_newton_raphson_fixedpoint #(parameter n = 32, parameter m = 16, parameter max_iterations = 16)(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

    // FSM States
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        CALC = 2'b01,
        DONE = 2'b10
    } fsm_state_t;

    // Registers and Wires
    reg [n-1:0] X_reg;             // Register to store input X
    reg [n-1:0] y_current;         // Current estimate of sqrt
    reg [n-1:0] y_next;            // Next estimate of sqrt
    reg [3:0] iteration_count;     // Iteration counter
    reg [1:0] fsm_state;           // Current state of FSM

    // Helper wire for division calculation
    wire [n+m-1:0] division_result;

    // Step 1: Define Parameters and Registers
    // Initialize registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            fsm_state <= IDLE;
            X_reg <= 0;
            y_current <= 0;
            iteration_count <= 0;
            ready <= 0;
        end else begin
            case (fsm_state)
                // Step 2: FSM Implementation - IDLE state
                IDLE: begin
                    ready <= 0;
                    if (start) begin
                        X_reg <= X;
                        y_current <= X >> 1; // Initial guess: X/2
                        iteration_count <= 0;
                        fsm_state <= CALC;
                    end
                end

                // Step 2: FSM Implementation - CALC state
                CALC: begin
                    if (iteration_count < max_iterations) begin
                        // Step 3: Fixed-Point Arithmetic Operations
                        y_next <= (y_current + division_result[n-1:0]) >> 1;
                        iteration_count <= iteration_count + 1;
                        // Step 4: Check for convergence or max iterations
                        if (y_next == y_current) begin
                            fsm_state <= DONE;
                        end else begin
                            y_current <= y_next;
                        end
                    end else begin
                        fsm_state <= DONE;
                    end
                end

                // Step 2: FSM Implementation - DONE state
                DONE: begin
                    sqrt_result <= y_current;
                    ready <= 1;
                    // Remain in DONE state until reset
                end
            endcase
        end
    end

    // Step 5: Helper module for division using fixed-point arithmetic
    fixed_point_divider #(n, m) divider (
        .numerator(X_reg << m), // Shift to accommodate fractional bits
        .denominator(y_current),
        .result(division_result)
    );

endmodule

// Helper module for fixed-point division
module fixed_point_divider #(parameter n = 32, parameter m = 16)(
    input [n+m-1:0] numerator,
    input [n-1:0] denominator,
    output [n+m-1:0] result
);
    assign result = numerator / denominator;
endmodule