module sqrt_newton_raphson_fixedpoint #(
    parameter n = 16,  // Total bit-width
    parameter m = 8    // Number of fractional bits
)(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

    // Step 2: Declare Internal Registers and Wires
    reg [n-1:0] X_reg;
    reg [n-1:0] y;         // Current approximation of the square root
    reg [n-1:0] y_next;    // Next approximation of the square root
    reg [3:0] iteration_count; // Counter for iteration limit
    reg [1:0] state;       // FSM state

    // FSM State Declaration
    localparam IDLE = 2'b00,
               INIT = 2'b01,
               CALC = 2'b10,
               DONE = 2'b11;

    // Step 4: FSM State Transitions and Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            state <= IDLE;
            ready <= 0;
            sqrt_result <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Step 4: Transition from IDLE to INIT on 'start'
                    ready <= 0;
                    if (start) begin
                        state <= INIT;
                    end
                end
                INIT: begin
                    // Step 5: Initialize and Latch Input Data
                    X_reg <= X;
                    y <= X >> 1;  // Initial guess: half of X
                    iteration_count <= 0;
                    state <= CALC;
                end
                CALC: begin
                    // Step 6: Perform Iterative Calculations
                    y_next <= (y + ((X_reg << m) / y)) >> 1; // y_next = (y + X/y) / 2
                    iteration_count <= iteration_count + 1;

                    // Step 7: Check for Convergence
                    if ((y_next == y) || (iteration_count == 15)) begin
                        state <= DONE;
                    end else begin
                        y <= y_next;
                    end
                end
                DONE: begin
                    // Step 9: Output the Result
                    sqrt_result <= y;
                    ready <= 1;
                    // Wait for external reset to return to IDLE
                end
            endcase
        end
    end

endmodule