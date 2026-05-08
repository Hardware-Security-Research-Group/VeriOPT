// Top-level module for Square Root Calculation using Newton-Raphson Method
module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16, // Total bit-width
    parameter M = 8,  // Number of fractional bits
    parameter ITER_MAX = 10 // Maximum number of iterations
)(
    input wire clk,
    input wire rst,
    input wire start,
    input wire [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

    // Define internal states for FSM
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        INIT = 2'b01,
        CALC = 2'b10,
        DONE = 2'b11
    } state_t;
    state_t state, next_state;

    // Registers for internal computations
    reg [N-1:0] X_reg; // Register to store input X
    reg [N+M-1:0] y, y_next; // Registers for current and next y value
    reg [3:0] iteration_count; // Counter for iterations
    wire [N+M-1:0] X_scaled; // Scaled X for fixed-point division

    // Fix: Update parameter names to match testbench (N, M, ITER_MAX)
    // Fix: Add ITER_MAX parameter for controlling maximum iterations

    // Step 1: Declare Module and Ports
    // Step 2: Define Parameters and Registers
    assign X_scaled = X_reg << M; // Scale X for fixed-point division

    // Step 3: Finite State Machine (FSM)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // Combinational logic for state transitions and output logic
    always @(*) begin
        // Default assignments
        next_state = state;
        ready = 1'b0;
        sqrt_result = 0;
        y_next = y;

        case (state)
            IDLE: begin
                if (start) begin
                    next_state = INIT;
                end
            end

            INIT: begin
                // Initialize registers
                y = (X_reg != 0) ? X_reg : 1; // Fix: Avoid division by zero by initializing y to X_reg or 1
                iteration_count = 0;
                next_state = CALC;
            end

            CALC: begin
                // Perform Newton-Raphson iteration
                y_next = (y + (X_scaled / y)) >> 1;
                // Fix: Use ITER_MAX for limiting iterations
                if (iteration_count >= ITER_MAX || (y_next == y)) begin
                    next_state = DONE;
                end else begin
                    y = y_next;
                    iteration_count = iteration_count + 1;
                end
            end

            DONE: begin
                // Output the final result
                sqrt_result = y;
                ready = 1'b1;
                // Wait for reset to return to IDLE
            end
        endcase
    end

    // Step 4: Handle Fixed-Point Arithmetic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            X_reg <= 0;
            y <= 0;
        end else if (state == IDLE && start) begin
            X_reg <= X; // Latch input X when start is activated
        end
    end

endmodule