module gradient_descent_poly #(
    parameter n = 16,  // Bit-width
    parameter m = 8    // Number of fractional bits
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

// FSM State Definitions
parameter IDLE = 2'd0,
          CALC = 2'd1,
          DONE = 2'd2;

// Registers and Wires
reg signed [n-1:0] x_reg; // Store current x
reg signed [n+m-1:0] f_x_derivative; // Extended bit-width for derivative
reg signed [n+m-1:0] alpha_f_x_derivative; // Intermediate product
reg [1:0] state; // FSM state
integer iteration_count; // Iteration counter

// Initialization and Reset Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all registers
        x_reg <= 0;
        x_next <= 0;
        f_x_derivative <= 0;
        alpha_f_x_derivative <= 0;
        state <= IDLE;
        ready <= 0;
        iteration_count <= 0;
    end else begin
        case (state)
            // IDLE State
            IDLE: begin
                ready <= 0;
                if (start) begin
                    x_reg <= x; // Latch input x
                    state <= CALC;
                end
            end

            // CALC State
            CALC: begin
                // Step 2: Derivative Calculation
                f_x_derivative <= ((2 * a * x_reg) >>> m) + b;

                // Step 3: Gradient Descent Update
                alpha_f_x_derivative <= (alpha * f_x_derivative) >>> m;
                x_next <= x_reg - alpha_f_x_derivative;

                iteration_count <= iteration_count + 1;

                // Check for convergence or max iterations
                if (iteration_count >= 1000) begin // Example max iteration
                    state <= DONE;
                end
            end

            // DONE State
            DONE: begin
                ready <= 1;
                // Stay in DONE until reset
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule