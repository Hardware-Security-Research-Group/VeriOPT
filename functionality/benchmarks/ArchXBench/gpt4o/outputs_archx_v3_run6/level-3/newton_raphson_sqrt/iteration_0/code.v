module sqrt_newton_raphson_fixedpoint #(
    parameter n = 16, // Total number of bits
    parameter m = 8   // Number of fractional bits
)(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

    // Define states for the FSM
    parameter IDLE  = 2'b00;
    parameter INIT  = 2'b01;
    parameter CALC  = 2'b10;
    parameter CHECK = 2'b11;
    parameter DONE  = 2'b100;

    reg [2:0] state; // Current state of the FSM
    reg [n-1:0] y;   // Current estimate of the square root
    reg [n-1:0] y_next; // Next estimate of the square root
    reg [n-1:0] X_reg;  // Latched input X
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
                    y_next <= (y + ((X_reg << m) / y)) >> 1;
                    iter_count <= iter_count + 1;
                    state <= CHECK; // Move to CHECK state
                end

                // Step 5: Separate Convergence Check
                CHECK: begin
                    // Check for convergence or iteration limit
                    if ((y == y_next) || (iter_count == 15)) begin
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