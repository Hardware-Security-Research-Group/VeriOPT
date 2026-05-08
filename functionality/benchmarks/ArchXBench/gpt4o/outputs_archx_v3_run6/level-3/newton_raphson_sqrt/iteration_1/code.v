module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16, // Total number of bits
    parameter M = 8,  // Number of fractional bits
    parameter ITER_MAX = 10  // Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

    // Define states for the FSM
    parameter IDLE  = 3'b000;
    parameter INIT  = 3'b001;
    parameter CALC  = 3'b010;
    parameter CHECK = 3'b011;
    parameter DONE  = 3'b100;

    reg [2:0] state; // Current state of the FSM
    reg [N-1:0] y;   // Current estimate of the square root
    reg [N-1:0] y_next; // Next estimate of the square root
    reg [N-1:0] X_reg;  // Latched input X
    reg [3:0] iter_count; // Iteration counter

    // Step 2: State Machine Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
        end else begin
            case (state)
                // Step 3: Input Latching
                IDLE: begin
                    if (start) begin
                        state <= INIT;
                        X_reg <= X;
                        ready <= 0;
                    end
                end

                INIT: begin
                    // Initialize variables
                    y <= X >> 1; // Initial guess
                    iter_count <= 0;
                    state <= CALC;
                end

                // Step 4: Iterative Calculation
                CALC: begin
                    // Perform Newton-Raphson iteration
                    y_next <= (y + ((X_reg << M) / y)) >> 1; // Using parameter M for scaling
                    iter_count <= iter_count + 1;
                    state <= CHECK; // Move to CHECK state
                end

                // Step 5: Separate Convergence Check
                CHECK: begin
                    // Check for convergence or iteration limit
                    if ((y == y_next) || (iter_count == ITER_MAX)) begin // Using ITER_MAX parameter for iteration limit
                        state <= DONE;
                    end else begin
                        y <= y_next; // Update y for next iteration
                        state <= CALC; // Continue calculations
                    end
                end

                // Step 6: Result Output and Ready Signal
                DONE: begin
                    sqrt_result <= y;
                    ready <= 1;
                end

            endcase
        end
    end

endmodule