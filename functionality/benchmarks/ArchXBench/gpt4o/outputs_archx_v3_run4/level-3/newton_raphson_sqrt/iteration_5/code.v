module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16,  // Total bit-width
    parameter M = 8,   // Number of fractional bits
    parameter ITER_MAX = 10 // Maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

    // Internal Registers and Wires
    reg [N-1:0] X_reg;
    reg [2*N-1:0] y;         // Further extended bit-width for better precision
    reg [2*N-1:0] y_next;    // Next approximation of the square root
    reg [$clog2(ITER_MAX):0] iteration_count; // Counter for iteration limit
    reg [1:0] state;       // FSM state

    // FSM State Declaration
    localparam IDLE = 2'b00,
               INIT = 2'b01,
               CALC = 2'b10,
               DONE = 2'b11;

    // FSM State Transitions and Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
        end else begin
            case (state)
                IDLE: begin
                    ready <= 0;
                    if (start) begin
                        state <= INIT;
                    end
                end
                INIT: begin
                    // Initialize and Latch Input Data
                    X_reg <= X;
                    y <= (X != 0) ? {X, {(M){1'b0}}} : 0;  // Improved initial guess with scaling
                    iteration_count <= 0;
                    state <= CALC;
                end
                CALC: begin
                    // Adjusted fixed-point arithmetic with further extended bit-width
                    y_next <= (y + ((X_reg << M) / y)) >> 1;
                    iteration_count <= iteration_count + 1;

                    // Simplified convergence check
                    if (((y_next - y) < 1) || (iteration_count >= ITER_MAX)) begin
                        state <= DONE;
                    end else begin
                        y <= y_next;
                    end
                end
                DONE: begin
                    // Output the Result
                    sqrt_result <= y[2*N-1:M];  // Scale back to original bit-width
                    ready <= 1;
                    // Wait for external reset to return to IDLE
                end
            endcase
        end
    end

endmodule