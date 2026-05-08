module sqrt_newton_raphson_fixedpoint #(
    parameter n = 32, // Total bit-width of the input and output
    parameter m = 16, // Number of fractional bits in the fixed-point representation
    parameter ITER_MAX = 100 // Maximum number of iterations to control convergence
)(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

    // State definitions for the FSM
    typedef enum logic [1:0] {IDLE, CALC, DONE} state_t;
    reg state, next_state;

    // Internal registers and wires
    reg [n-1:0] X_reg;
    reg [n-1:0] y_current, y_next;
    reg [31:0] iteration_count; // Support for up to 2^32 iterations if needed
    wire [n-1:0] div_result;
    wire [n-1:0] sum_result;
    wire convergence_check;

    // Step 2: State Machine Definition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // Step 3: Input Latching and Initialization
    always @(posedge clk) begin
        if (rst) begin
            X_reg <= 0;
            y_current <= 0;
            iteration_count <= 0;
        end else if (state == IDLE && start) begin
            X_reg <= X;
            y_current <= X >> 1; // Initial estimate
            iteration_count <= 0;
        end else if (state == CALC) begin
            y_current <= y_next;
            iteration_count <= iteration_count + 1;
        end
    end

    // Step 4: Iterative Calculation
    always @(*) begin
        case (state)
            IDLE: begin
                if (start)
                    next_state = CALC;
                else
                    next_state = IDLE;
            end
            CALC: begin
                if (convergence_check || iteration_count >= ITER_MAX) // Convergence or iteration limit
                    next_state = DONE;
                else
                    next_state = CALC;
            end
            DONE: begin
                next_state = DONE;
            end
            default: next_state = IDLE;
        endcase
    end

    // Division and sum calculation
    assign div_result = (X_reg << m) / y_current; // Perform X/y_current in fixed-point
    assign sum_result = y_current + div_result; // y_next = (y_current + X/y_current)
    assign y_next = sum_result >> 1; // Divide by 2

    // Convergence check
    assign convergence_check = (y_next == y_current);

    // Step 5: Output Assignment and Status Flag
    always @(posedge clk) begin
        if (rst) begin
            sqrt_result <= 0;
            ready <= 0;
        end else if (state == DONE) begin
            sqrt_result <= y_current;
            ready <= 1;
        end else begin
            ready <= 0;
        end
    end

endmodule